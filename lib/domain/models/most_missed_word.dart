import 'word.dart';

class MostMissedWord {
  final Word word;
  final int attempts;
  final int missCount;
  final double missRate;

  const MostMissedWord({
    required this.word,
    required this.attempts,
    required this.missCount,
    required this.missRate,
  });
}
