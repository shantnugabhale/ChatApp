import 'package:chatapp/core/theme.dart';
import 'package:flutter/material.dart';

class MessagesPage extends StatelessWidget {
  const MessagesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Messages", style: Theme.of(context).textTheme.titleLarge),
        centerTitle: false,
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: Text('Recent', style: Theme.of(context).textTheme.bodySmall),
          ),
          Container(
            height: 100,
            padding: EdgeInsets.all(5),
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildRecentContact('Shantnu', context),
                _buildRecentContact('Aniket', context),
                _buildRecentContact('Dharmraj', context),
                _buildRecentContact('Nishant', context),
                _buildRecentContact('Yuvraj', context),
                _buildRecentContact('Avinash', context),
                _buildRecentContact('Gaurav', context),
              ],
            ),
          ),
          SizedBox(height: 10.0,),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: DefaultColors.messageListPage,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10),
                  topRight: Radius.circular(10)
                )
              ),
              child: ListView(
                children: [
                  _buildMessageTile(
                    "Shantnu",
                    "hii kay karat aahes re tu badya",
                    "12:30",
                  ),
                  _buildMessageTile(
                    "Nishat",
                    "hii kay karat aahes re tu badya",
                    "12:30",
                  ),
                  _buildMessageTile(
                    "Dharmraj",
                    "hii kay karat aahes re tu badya",
                    "12:30",
                  ),
                  _buildMessageTile(
                    "Aniket",
                    "hii kay karat aahes re tu badya",
                    "12:30",
                  ),
                  _buildMessageTile(
                    "Avinash",
                    "hii kay karat aahes re tu badya",
                    "12:30",
                  ),
                  _buildMessageTile(
                    "Rohini",
                    "hii kay karat aahes re tu badya",
                    "12:30",
                  ),
                  _buildMessageTile(
                    "gaurav",
                    "hii kay karat aahes re tu badya",
                    "12:30",
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageTile(String name, String message, String time) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
      leading: CircleAvatar(
        radius: 30.0,
        backgroundImage: NetworkImage("https:/via.placeholder.com/150"),
      ),
      title: Text(
        name,
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
      subtitle: Text(
        message,
        style: TextStyle(color: Colors.grey, overflow: TextOverflow.ellipsis),
      ),
      trailing: Text(time, style: TextStyle(color: Colors.grey)),
    );
  }

  Widget _buildRecentContact(String name, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundImage: NetworkImage('https:/via.placeholder.com/150'),
          ),
          SizedBox(height: 5),
          Text(name, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}
