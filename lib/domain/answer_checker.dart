/// Normalizes input and verifies against accepted target answers.
class AnswerChecker {
  /// Map of canonical decompositions (base character + combining mark) to composed NFC character.
  static const Map<String, String> _combiningToNfc = {
    'a\u0300': '\u00E0', // à
    'a\u0301': '\u00E1', // á
    'a\u0302': '\u00E2', // â
    'a\u0303': '\u00E3', // ã
    'a\u0308': '\u00E4', // ä
    'a\u030A': '\u00E5', // å
    'c\u0327': '\u00E7', // ç
    'e\u0300': '\u00E8', // è
    'e\u0301': '\u00E9', // é
    'e\u0302': '\u00EA', // ê
    'e\u0308': '\u00EB', // ë
    'i\u0300': '\u00EC', // ì
    'i\u0301': '\u00ED', // í
    'i\u0302': '\u00EE', // î
    'i\u0308': '\u00EF', // ï
    'n\u0303': '\u00F1', // ñ
    'o\u0300': '\u00F2', // ò
    'o\u0301': '\u00F3', // ó
    'o\u0302': '\u00F4', // ô
    'o\u0303': '\u00F5', // õ
    'o\u0308': '\u00F6', // ö
    'u\u0300': '\u00F9', // ù
    'u\u0301': '\u00FA', // ú
    'u\u0302': '\u00FB', // û
    'u\u0308': '\u00FC', // ü
    'y\u0301': '\u00FD', // ý
    'y\u0308': '\u00FF', // ÿ
    // Bengali decomposed forms (e.g., ড + ় -> ড়, ঢ + ় -> ঢ়, য + ় -> য়)
    '\u09A1\u09BC': '\u09DD', // ড়
    '\u09A2\u09BC': '\u09DE', // ঢ়
    '\u09AF\u09BC': '\u09DF', // য়
  };

  /// Normalizes a string by:
  /// 1. Trimming leading and trailing whitespace.
  /// 2. Collapsing repeated whitespace into a single space.
  /// 3. Converting to lowercase.
  /// 4. Canonical Unicode NFC normalization.
  static String normalize(String input) {
    if (input.isEmpty) return '';

    // 1. Trim leading and trailing whitespace
    var result = input.trim();

    // 2. Collapse repeated whitespace into a single space
    result = result.replaceAll(RegExp(r'\s+'), ' ');

    // 3. Lowercase
    result = result.toLowerCase();

    // 4. Unicode NFC normalization (composing decomposed character pairs)
    _combiningToNfc.forEach((decomposed, composed) {
      result = result.replaceAll(decomposed, composed);
    });

    return result;
  }

  /// Checks if the provided [userInput] strictly matches any string in [acceptedAnswers].
  /// No partial credit.
  static bool check(String userInput, List<String> acceptedAnswers) {
    final normalizedInput = normalize(userInput);
    if (normalizedInput.isEmpty) return false;

    for (final accepted in acceptedAnswers) {
      if (normalizedInput == normalize(accepted)) {
        return true;
      }
    }
    return false;
  }
}
