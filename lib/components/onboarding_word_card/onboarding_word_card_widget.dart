import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'onboarding_word_card_model.dart';
export 'onboarding_word_card_model.dart';

/// DSL component OnboardingWordCard
class OnboardingWordCardWidget extends StatefulWidget {
  const OnboardingWordCardWidget({
    super.key,
    String? term,
    String? partOfSpeech,
    String? definition,
    bool? showDefinition,
    String? pronunciation,
    String? language,
  })  : term = term ?? 'Yūgen',
        partOfSpeech = partOfSpeech ?? 'noun',
        definition = definition ??
            'A profound, quiet awareness of the beauty of the universe.',
        showDefinition = showDefinition ?? true,
        pronunciation = pronunciation ?? '/yoo-gen/',
        language = language ?? 'JAPANESE';

  final String term;
  final String partOfSpeech;
  final String definition;
  final bool showDefinition;
  final String pronunciation;
  final String language;

  @override
  State<OnboardingWordCardWidget> createState() =>
      _OnboardingWordCardWidgetState();
}

class _OnboardingWordCardWidgetState extends State<OnboardingWordCardWidget> {
  late OnboardingWordCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OnboardingWordCardModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: AlignmentDirectional(0.0, -1.0),
      children: [
        Align(
          alignment: AlignmentDirectional(0.0, -1.0),
          child: Container(
            width: double.infinity,
            height: 96.0,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  FlutterFlowTheme.of(context).onboardingVignetteTop,
                  FlutterFlowTheme.of(context).imageryClear
                ],
                stops: [0.0, 1.0],
                begin: AlignmentDirectional(0.0, -1.0),
                end: AlignmentDirectional(0, 1.0),
              ),
            ),
          ),
        ),
        Align(
          alignment: AlignmentDirectional(0.0, -1.0),
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 18.0, 16.0, 0.0),
            child: AutoSizeText(
              widget.term,
              textAlign: TextAlign.center,
              maxLines: 1,
              style: FlutterFlowTheme.of(context).onboardingWordHero.override(
                fontFamily: 'Gendy',
                color: FlutterFlowTheme.of(context).imageryCream,
                fontSize: 42.0,
                letterSpacing: 0.0,
                fontWeight: FontWeight.normal,
                shadows: [
                  Shadow(
                    color: FlutterFlowTheme.of(context).onboardingShadow,
                    offset: Offset(0.0, 3.0),
                    blurRadius: 16.0,
                  )
                ],
              ),
            ),
          ),
        ),
        if (widget.showDefinition)
          Align(
            alignment: AlignmentDirectional(0.0, 1.0),
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    FlutterFlowTheme.of(context).imageryClear,
                    FlutterFlowTheme.of(context).onboardingVignetteMid,
                    FlutterFlowTheme.of(context).onboardingVignetteBottom
                  ],
                  stops: [0.0, 0.32, 1.0],
                  begin: AlignmentDirectional(0.0, -1.0),
                  end: AlignmentDirectional(0, 1.0),
                ),
              ),
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(16.0, 44.0, 16.0, 16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
                  crossAxisAlignment: (FFCrossAxisAlignment.start).flutterValue,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment:
                          (FFMainAxisAlignment.start).flutterValue,
                      crossAxisAlignment:
                          (FFCrossAxisAlignment.center).flutterValue,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          widget.pronunciation,
                          maxLines: 1,
                          style:
                              FlutterFlowTheme.of(context).labelSmall.override(
                                    fontFamily: 'BlauerNue',
                                    color: FlutterFlowTheme.of(context)
                                        .onboardingAmber,
                                    letterSpacing: 0.0,
                                  ),
                        ),
                        Text(
                          '·',
                          style: FlutterFlowTheme.of(context)
                              .labelSmall
                              .override(
                                fontFamily: 'BlauerNue',
                                color:
                                    FlutterFlowTheme.of(context).imageryMuted,
                                letterSpacing: 0.0,
                              ),
                        ),
                        Text(
                          widget.partOfSpeech,
                          maxLines: 1,
                          style: FlutterFlowTheme.of(context)
                              .labelSmall
                              .override(
                                fontFamily: 'BlauerNue',
                                color: FlutterFlowTheme.of(context).imageryMint,
                                letterSpacing: 0.0,
                              ),
                        ),
                      ].divide(SizedBox(width: 6.0)),
                    ),
                    Text(
                      widget.definition,
                      maxLines: 3,
                      style: FlutterFlowTheme.of(context).bodySmall.override(
                            fontFamily: 'BlauerNue',
                            color: FlutterFlowTheme.of(context).imageryCream,
                            letterSpacing: 0.0,
                            lineHeight: 1.35,
                          ),
                    ),
                    Text(
                      '(${widget.language})',
                      maxLines: 1,
                      style: FlutterFlowTheme.of(context)
                          .onboardingMicro
                          .override(
                            fontFamily: 'BlauerNue',
                            color: FlutterFlowTheme.of(context).imageryMuted,
                            fontSize: 11.0,
                            letterSpacing: 1.4,
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                  ].divide(SizedBox(height: 5.0)),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
