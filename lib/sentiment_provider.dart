import 'package:flutter/material.dart';
import 'package:flutter_gemini/flutter_gemini.dart';

class SentimentProvider extends ChangeNotifier {
  bool isLoading = false;
  String? sentiment;
  String? lastText;

  Future<void> analyzeSentiment(String text) async {
    if (text.trim().isEmpty) return;

    isLoading = true;
    sentiment = null;
    lastText = text;
    notifyListeners();

    final prompt =
        """
    Analyze the sentiment of this text and respond with exactly one word:
    Positive, Negative, or Neutral.
    Text: "$text"
    """;

    final response = await Gemini.instance.prompt(parts: [Part.text(prompt)]);
    final result = response?.output?.trim() ?? 'Unknown';

    await Future.delayed(const Duration(milliseconds: 400));

    sentiment = result;
    isLoading = false;
    notifyListeners();
  }

  String get emoji {
    switch (sentiment?.toLowerCase()) {
      case 'positive':
        return '😊';
      case 'negative':
        return '😞';
      case 'neutral':
        return '😐';
      default:
        return '🤔';
    }
  }

  Color get color {
    switch (sentiment?.toLowerCase()) {
      case 'positive':
        return const Color(0xFF4CAF50);
      case 'negative':
        return const Color(0xFFF44336);
      case 'neutral':
        return const Color(0xFFFFC107);
      default:
        return const Color(0xFFFFFFFF);
    }
  }
}
