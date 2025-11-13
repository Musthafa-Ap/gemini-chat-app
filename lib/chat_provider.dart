import 'package:flutter/material.dart';
import 'package:flutter_gemini/flutter_gemini.dart';

class ChatProvider with ChangeNotifier {
  List<Map<String, String>> messagesList = [];


bool isLoading=false;

  void sendMessage(String text) {
    isLoading=true;
    messagesList.add({"userType": "user", "message": text});
    notifyListeners();

    Gemini.instance
        .prompt(parts: [Part.text(text)])
        .then((value) {
          messagesList.add({
            "userType": "gemini",
            "message": value?.output ?? '',
          });
          isLoading=false;
          notifyListeners();
        })
        .catchError((e) {
          print('error ${e}');
        });
  }
}
