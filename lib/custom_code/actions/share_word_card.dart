// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:ui' as ui;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';

/// Renders the word as a 1080x1350 share card (artwork, word, part of
/// speech, pronunciation, definition) off screen and opens the share sheet
/// with the PNG and a link back into the app.
Future shareWordCard(
  BuildContext context,
  String? wordId,
  String? term,
  String? partOfSpeech,
  String? pronunciation,
  String? definition,
  String? imageUrl,
  ColoursStruct? colours,
) async {
  final word = term ?? '';
  // Anchor for the iPad share popover, read before any await.
  Rect? origin;
  final box = context.findRenderObject();
  if (box is RenderBox && box.hasSize) {
    origin = box.localToGlobal(Offset.zero) & box.size;
  }
  final link = (wordId ?? '').isEmpty
      ? 'https://lexity.connectio.com.au/start'
      : 'https://lexity.connectio.com.au/start?id=$wordId';

  // The artwork must be decoded before capture, or the card renders blank.
  ImageProvider? artwork;
  if ((imageUrl ?? '').isNotEmpty) {
    artwork = CachedNetworkImageProvider(getCORSProxyUrl(imageUrl!));
    try {
      await precacheImage(artwork, context);
    } catch (_) {
      artwork = null;
    }
  }
  if (!context.mounted) {
    return;
  }

  try {
    final bytes = await ScreenshotController().captureFromWidget(
      _shareCard(
        term: word,
        meta: [partOfSpeech ?? '', pronunciation ?? '']
            .where((s) => s.trim().isNotEmpty)
            .join('    '),
        definition: definition ?? '',
        colours: colours,
        artwork: artwork,
      ),
      context: context,
      targetSize: const Size(360, 450),
      pixelRatio: 3,
      delay: const Duration(milliseconds: 150),
    );
    final name = word.isEmpty
        ? 'lexity-word'
        : 'lexity-${word.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '-')}';
    await Share.shareXFiles(
      [XFile.fromData(bytes, mimeType: 'image/png', name: '$name.png')],
      text: word.isEmpty ? link : '$word on Lexity: $link',
      sharePositionOrigin: origin,
    );
  } catch (_) {
    // Fall back to the link so sharing never silently does nothing.
    await Share.share(link, sharePositionOrigin: origin);
  }
}

Widget _shareCard({
  required String term,
  required String meta,
  required String definition,
  ColoursStruct? colours,
  ImageProvider? artwork,
}) {
  final vibrant = colorFromCssString(colours?.vibrant ?? '',
      defaultColor: const Color(0xFFF4E9D8));
  final glow = colorFromCssString(colours?.lightVibrant ?? '',
      defaultColor: const Color(0xFF14181B));
  final dark = colorFromCssString(colours?.darkMuted ?? '',
      defaultColor: const Color(0xFF14181B));
  const cream = Color(0xFFFFFBF4);

  return Directionality(
    textDirection: ui.TextDirection.ltr,
    child: SizedBox(
      width: 360,
      height: 450,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ColoredBox(color: dark),
          if (artwork != null) Image(image: artwork, fit: BoxFit.cover),
          // Darken top and bottom so the text reads on any artwork.
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.35),
                  Colors.transparent,
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.82),
                ],
                stops: const [0, 0.28, 0.45, 1],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 26, 22, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    term,
                    maxLines: 1,
                    style: TextStyle(
                      fontFamily: 'Gendy',
                      fontSize: 64,
                      height: 1.05,
                      color: vibrant,
                      shadows: [
                        Shadow(
                            color: glow,
                            offset: const Offset(2, 2),
                            blurRadius: 10),
                        Shadow(color: glow, blurRadius: 36),
                      ],
                    ),
                  ),
                ),
                const Spacer(),
                if (meta.isNotEmpty)
                  Text(
                    meta,
                    style: const TextStyle(
                      fontFamily: 'BlauerNue',
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      fontStyle: FontStyle.italic,
                      color: cream,
                      letterSpacing: 0.4,
                    ),
                  ),
                if (definition.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    definition,
                    maxLines: 5,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: 'BlauerNue',
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      height: 1.3,
                      color: cream,
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                Row(
                  children: [
                    Text(
                      'Lexity',
                      style: TextStyle(
                        fontFamily: 'Gendy',
                        fontSize: 18,
                        color: vibrant,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      'lexity.connectio.com.au',
                      style: TextStyle(
                        fontFamily: 'BlauerNue',
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: cream.withValues(alpha: 0.75),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
