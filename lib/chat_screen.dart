import 'package:flutter/material.dart';
import 'package:gemini_chat_app/chat_provider.dart';
import 'package:provider/provider.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ChatProvider chatProvider = context.watch<ChatProvider>();
    final TextEditingController promptController = TextEditingController();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Text('Gemini Chat App', style: TextStyle(color: Colors.white)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Expanded(
              child: ListView.separated(
                itemBuilder: (context, index) {
                  String? userType =
                      chatProvider.messagesList[index]["userType"];
                  String? message = chatProvider.messagesList[index]["message"];

                  if (userType == "user") {
                    return Align(
                      alignment: Alignment.centerRight,
                      child: Container(
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.deepPurple.shade100,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(message!),
                      ),
                    );
                  } else {
                    return Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        margin: EdgeInsets.only(right: 30),
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(message!),
                      ),
                    );
                  }
                },
                separatorBuilder: (context, index) => SizedBox(height: 10),
                itemCount: chatProvider.messagesList.length,
              ),
            ),
            if (chatProvider.isLoading) CircularProgressIndicator(),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: promptController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Ask Gemini something...',
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () {
                    if (promptController.text.isNotEmpty) {
                      chatProvider.sendMessage(promptController.text);
                      promptController.clear();
                    }
                  },
                  icon: Icon(Icons.send),
                ),
              ],
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
