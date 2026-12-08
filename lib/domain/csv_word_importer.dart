import 'models/csv_import_result.dart';
import 'models/word.dart';
import 'word_validator.dart';

class CsvWordImporter {
  /// Parses raw CSV content and validates each row according to Part B specifications.
  static CsvImportResult parseCsv(String csvContent, {String? authorId}) {
    final lines = csvContent.split(RegExp(r'\r?\n'));
    final List<Word> validWords = [];
    final List<CsvRowError> errors = [];
    int totalDataRows = 0;

    int startIndex = 0;
    // Check for header row
    if (lines.isNotEmpty) {
      final firstLine = lines.first.trim().toLowerCase();
      if (firstLine.contains('bangla') &&
          (firstLine.contains('accepted') || firstLine.contains('level'))) {
        startIndex = 1;
      }
    }

    final now = DateTime.now();

    for (int i = startIndex; i < lines.length; i++) {
      final rawLine = lines[i].trim();
      if (rawLine.isEmpty) continue;

      totalDataRows++;
      final rowNumber = i + 1;

      final columns = _parseCsvLine(rawLine);
      if (columns.length < 4) {
        errors.add(
          CsvRowError(
            rowNumber: rowNumber,
            rawRow: rawLine,
            errorMessage: 'Expected 4 columns (bangla, accepted, level, difficulty), found ${columns.length}.',
          ),
        );
        continue;
      }

      final bangla = columns[0].trim();
      final acceptedRaw = columns[1].trim();
      final levelRaw = columns[2].trim();
      final difficultyRaw = columns[3].trim().toLowerCase();

      // 1. Validate Bangla
      final banglaErr = WordValidator.validateBangla(bangla);
      if (banglaErr != null) {
        errors.add(CsvRowError(rowNumber: rowNumber, rawRow: rawLine, errorMessage: banglaErr));
        continue;
      }

      // 2. Validate Accepted Spellings (separated by |)
      final acceptedList = acceptedRaw
          .split('|')
          .map((s) => s.trim())
          .where((s) => s.isNotEmpty)
          .toList();

      final acceptedErr = WordValidator.validateAcceptedSpellings(acceptedList);
      if (acceptedErr != null) {
        errors.add(CsvRowError(rowNumber: rowNumber, rawRow: rawLine, errorMessage: acceptedErr));
        continue;
      }

      // 3. Validate Level
      final level = int.tryParse(levelRaw);
      final levelErr = WordValidator.validateLevel(level);
      if (levelErr != null) {
        errors.add(CsvRowError(rowNumber: rowNumber, rawRow: rawLine, errorMessage: levelErr));
        continue;
      }

      // 4. Validate Difficulty
      final diffErr = WordValidator.validateDifficulty(difficultyRaw);
      if (diffErr != null) {
        errors.add(CsvRowError(rowNumber: rowNumber, rawRow: rawLine, errorMessage: diffErr));
        continue;
      }

      // Generate a deterministic slug or unique word ID
      final firstSpellingSlug = acceptedList.first.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '_').toLowerCase();
      final wordId = 'w_${level}_${firstSpellingSlug}_${now.millisecondsSinceEpoch}_$i';

      validWords.add(
        Word(
          id: wordId,
          bangla: bangla,
          accepted: acceptedList,
          level: level!,
          difficulty: difficultyRaw,
          example: '',
          createdBy: authorId,
          updatedAt: now,
          isActive: true,
        ),
      );
    }

    return CsvImportResult(
      validWords: validWords,
      errors: errors,
      totalRows: totalDataRows,
    );
  }

  static List<String> _parseCsvLine(String line) {
    final List<String> result = [];
    final StringBuffer current = StringBuffer();
    bool insideQuotes = false;

    for (int i = 0; i < line.length; i++) {
      final char = line[i];
      if (char == '"') {
        insideQuotes = !insideQuotes;
      } else if (char == ',' && !insideQuotes) {
        result.add(current.toString());
        current.clear();
      } else {
        current.write(char);
      }
    }
    result.add(current.toString());
    return result;
  }
}
