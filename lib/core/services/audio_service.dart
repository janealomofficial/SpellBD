import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:just_audio/just_audio.dart';

class AudioService {
  static final AudioService _instance = AudioService._internal();
  factory AudioService() => _instance;
  AudioService._internal();

  final AudioPlayer _audioPlayer = AudioPlayer();
  final FlutterTts _flutterTts = FlutterTts();
  bool _ttsInitialized = false;

  Future<void> _initTtsIfNeeded() async {
    if (_ttsInitialized) return;
    try {
      await _flutterTts.setLanguage('en-US');
      await _flutterTts.setSpeechRate(0.45);
      await _flutterTts.setVolume(1.0);
      await _flutterTts.setPitch(1.0);
      _ttsInitialized = true;
    } catch (_) {
      // Offline fallback handling
    }
  }

  /// Plays English pronunciation for a word:
  /// 1. Tries pre-recorded bundled audio at assets/audio/{wordId}.mp3 with just_audio.
  /// 2. If missing or fails, seamlessly falls back to offline English text-to-speech (flutter_tts).
  /// Guarantees: Never throws or crashes if audio file is missing or platform audio fails.
  Future<void> playPronunciation({
    required String wordId,
    required String englishSpelling,
  }) async {
    final assetPath = 'assets/audio/$wordId.mp3';

    try {
      // Check if audio asset exists in bundle
      await rootBundle.load(assetPath);

      // Asset exists, play via just_audio
      await _audioPlayer.setAsset(assetPath);
      await _audioPlayer.play();
      return;
    } catch (_) {
      // Pre-recorded audio missing or failed -> fallback to flutter_tts
    }

    try {
      await _initTtsIfNeeded();
      if (englishSpelling.trim().isNotEmpty) {
        await _flutterTts.speak(englishSpelling.trim());
      }
    } catch (_) {
      // Fail safely without disrupting gameplay
    }
  }

  void dispose() {
    _audioPlayer.dispose();
    _flutterTts.stop();
  }
}
