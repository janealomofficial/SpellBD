class WordValidator {
  static String? validateBangla(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Bangla word is required. (বাংলা শব্দ আবশ্যক)';
    }
    return null;
  }

  static String? validateAcceptedSpellings(List<String> spellings) {
    if (spellings.isEmpty) {
      return 'At least one accepted English spelling is required.';
    }
    final seen = <String>{};
    for (final s in spellings) {
      final clean = s.trim().toLowerCase();
      if (clean.isEmpty) {
        return 'Spellings cannot be empty.';
      }
      if (seen.contains(clean)) {
        return 'Duplicate spelling "$s" detected.';
      }
      seen.add(clean);
    }
    return null;
  }

  static String? validateLevel(int? level) {
    if (level == null || level < 1 || level > 10) {
      return 'Level must be between 1 and 10.';
    }
    return null;
  }

  static String? validateDifficulty(String? difficulty) {
    if (difficulty == null || difficulty.trim().isEmpty) {
      return 'Difficulty is required.';
    }
    final clean = difficulty.trim().toLowerCase();
    if (clean != 'easy' && clean != 'medium' && clean != 'hard') {
      return 'Difficulty must be Easy, Medium, or Hard.';
    }
    return null;
  }

  static String? validateAudioPath(String? path) {
    if (path == null || path.trim().isEmpty) return null;
    final clean = path.trim().toLowerCase();
    if (!clean.endsWith('.mp3')) {
      return 'Audio file must be an MP3 format (.mp3).';
    }
    return null;
  }
}
