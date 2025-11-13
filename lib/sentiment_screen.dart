import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:gemini_chat_app/sentiment_provider.dart';
import 'package:provider/provider.dart';

class SentimentScreen extends StatefulWidget {
  const SentimentScreen({super.key});

  @override
  State<SentimentScreen> createState() => _SentimentScreenState();
}

class _SentimentScreenState extends State<SentimentScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final sentimentProvider = context.watch<SentimentProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('FeelSense'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              maxLines: 4,
              style: const TextStyle(fontSize: 16),
              decoration: InputDecoration(
                hintText: 'Type something to analyze...',
                filled: true,
                fillColor: Colors.white10,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: sentimentProvider.isLoading
                  ? null
                  : () {
                      FocusScope.of(context).unfocus();
                      context.read<SentimentProvider>().analyzeSentiment(
                        _controller.text,
                      );
                    },
              icon: const Icon(Icons.analytics_outlined),
              label: const Text("Analyze"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 40),
            if (sentimentProvider.isLoading)
              const CircularProgressIndicator(color: Colors.deepPurple)
            else if (sentimentProvider.sentiment != null)
              Container(
                // duration: const Duration(milliseconds: 600),
                padding: const EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 16,
                ),
                decoration: BoxDecoration(
                  color: sentimentProvider.color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: sentimentProvider.color,
                    width: 2.0,
                  ),
                ),
                child: Column(
                  children: [
                    Text(
                      sentimentProvider.emoji,
                      style: const TextStyle(fontSize: 60),
                    ),
                    const SizedBox(height: 10),
                    AnimatedTextKit(
                      animatedTexts: [
                        TypewriterAnimatedText(
                          sentimentProvider.sentiment!,
                          textStyle: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: sentimentProvider.color,
                          ),
                          speed: const Duration(milliseconds: 80),
                        ),
                      ],
                      isRepeatingAnimation: false,
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
