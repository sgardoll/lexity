
import '/backend/backend.dart';

/// Rotates the queried lexicon so the document matching a Start page ID is
/// the first card.
List<LexiconRecord>? rotateLexiconToId(
  List<LexiconRecord>? lexicon,
  String? id,
) {
  if (lexicon == null || lexicon.isEmpty || id == null || id.isEmpty) {
    return lexicon ?? [];
  }

  final index = lexicon.indexWhere((document) => document.reference.id == id);
  if (index <= 0) {
    return lexicon;
  }

  return [
    ...lexicon.sublist(index),
    ...lexicon.sublist(0, index),
  ];
}
