import 'word.dart';

class CsvRowError {
  final int rowNumber;
  final String rawRow;
  final String errorMessage;

  const CsvRowError({
    required this.rowNumber,
    required this.rawRow,
    required this.errorMessage,
  });
}

class CsvImportResult {
  final List<Word> validWords;
  final List<CsvRowError> errors;
  final int totalRows;

  const CsvImportResult({
    required this.validWords,
    required this.errors,
    required this.totalRows,
  });

  int get successCount => validWords.length;
  int get failureCount => errors.length;
  bool get hasErrors => errors.isNotEmpty;
}
