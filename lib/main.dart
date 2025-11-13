import 'package:flutter/material.dart';
import 'package:flutter_gemini/flutter_gemini.dart';
import 'package:gemini_chat_app/chat_provider.dart';
import 'package:gemini_chat_app/sentiment_provider.dart';
import 'package:gemini_chat_app/sentiment_screen.dart';
import 'package:provider/provider.dart';

import 'chat_screen.dart';

void main() {
  Gemini.init(apiKey: "AIzaSyAYFgyqAUFeaR3CS1iWV0qpW4sJ5aXZqTk");

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ChatProvider()),

        ChangeNotifierProvider(create: (_) => SentimentProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      // home: const ChatScreen(),
      home: SentimentScreen(),
    );
  }
}
