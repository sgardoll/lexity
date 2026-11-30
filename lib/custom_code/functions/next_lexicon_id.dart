
import '/backend/backend.dart';

/// Id of the lexicon card after current (wraps around); null if current is
/// not in the list.
String? nextLexiconId(
  List<LexiconRecord>? lexicon,
  LexiconRecord? current,
) {
  if (lexicon == null || lexicon.isEmpty || current == null) {
    return null;
  }
  final index = lexicon.indexWhere((doc) => doc.reference == current.reference);
  if (index < 0) {
    return null;
  }
  return lexicon[(index + 1) % lexicon.length].reference.id;
}
