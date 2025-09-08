import 'package:chatapp/core/theme.dart';
import 'package:flutter/material.dart';

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            CircleAvatar(
              backgroundImage: NetworkImage("https:/via.placeholder.com/150"),
            ),
            SizedBox(width: 10),
            Text(
              'Shantnu Gabhale',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 70,
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.search, color: Colors.white),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: EdgeInsets.all(20),
              children: [
                _buildReceivedMessage(context, "Test Text"),
                _buildReceivedMessage(
                  context,
                  "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                ),
                _buildSentMessage(
                  context,
                  "This tutorial covers everything from setting",
                ),
                _buildReceivedMessage(
                  context,
                  " 1960s with the release of Letraset sheets",
                ),
              ],
            ),
          ),
          _buildSentMessageInput(),
        ],
      ),
    );
  }
}

_buildSentMessageInput() {
  return Container(
    decoration: BoxDecoration(
      color: DefaultColors.sentMessageInput,
      borderRadius: BorderRadius.circular(25),
    ),
    margin: EdgeInsets.all(10),
    padding: EdgeInsets.symmetric(horizontal: 15),
    child: Row(
      children: [
        GestureDetector(
          child: Icon(Icons.camera_alt, color: Colors.grey),
          onTap: () {},
        ),
        SizedBox(width: 10),
        Expanded(
          child: TextField(
            decoration: InputDecoration(
              hintText: "Message",
              hintStyle: TextStyle(color: Colors.grey),
              border: InputBorder.none,
            ),
            style: TextStyle(color: Colors.white),
          ),
        ),
        SizedBox(width: 10),
        GestureDetector(child: Icon(Icons.send, color: Colors.grey)),
      ],
    ),
  );
}

_buildSentMessage(BuildContext context, String message) {
  return Align(
    alignment: Alignment.centerRight,
    child: Container(
      margin: EdgeInsets.only(left: 40.0, top: 5, bottom: 5),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: DefaultColors.senderMessage,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Text(message, style: Theme.of(context).textTheme.bodyMedium),
    ),
  );
}

_buildReceivedMessage(BuildContext context, String message) {
  return Align(
    alignment: Alignment.centerLeft,
    child: Container(
      margin: EdgeInsets.only(right: 40.0, top: 5, bottom: 5),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: DefaultColors.receiverMessage,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Text(message, style: Theme.of(context).textTheme.bodyMedium),
    ),
  );
}
