import 'package:flutter/material.dart';

class MissionPage extends StatelessWidget {
  const MissionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Active Missions")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Card(
            color: Colors.white10,
            child: ListTile(
              leading: Icon(Icons.star, color: Colors.orange),
              title: Text("Operation: Red Horizon"),
              subtitle: Text("Progress: 80%"),
              trailing: Icon(Icons.chevron_right),
            ),
          ),
          Card(
            color: Colors.white10,
            child: ListTile(
              leading: Icon(Icons.flag, color: Colors.blue),
              title: Text("Operation: Blue Ocean"),
              subtitle: Text("Progress: 20%"),
              trailing: Icon(Icons.chevron_right),
            ),
          ),
        ],
      ),
    );
  }
}