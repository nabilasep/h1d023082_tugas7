import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:h1d023082_tugas7/side_menu.dart';
import 'dart:convert'; 

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  String _username = "";
  List<Map<String, dynamic>> _userList = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _username = prefs.getString('username') ?? "Tamu";
      String? storedUsers = prefs.getString('user_database');
      if (storedUsers != null) {
        _userList = List<Map<String, dynamic>>.from(jsonDecode(storedUsers));
      } else {
        _userList = [
          {'name': 'Budi Santoso', 'role': 'Staff Gudang'},
          {'name': 'Siti Aminah', 'role': 'Kasir'},
        ];
      }
    });
  }

  void _addNewUser(String name, String role) async {
    setState(() {
      _userList.add({'name': name, 'role': role});
    });
    _saveToStorage();
  }

  void _deleteUser(int index) {
    setState(() {
      _userList.removeAt(index);
    });
    _saveToStorage();
  }

  void _saveToStorage() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_database', jsonEncode(_userList));
  }

  void _showAddUserDialog() {
    final TextEditingController nameController = TextEditingController();
    final TextEditingController roleController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Tambah User Baru"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: "Nama Lengkap"),
              ),
              TextField(
                controller: roleController,
                decoration: const InputDecoration(labelText: "Jabatan / Peran"),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Batal"),
            ),
            ElevatedButton(
              onPressed: () {
                if (nameController.text.isNotEmpty && roleController.text.isNotEmpty) {
                  _addNewUser(nameController.text, roleController.text);
                  Navigator.pop(context); 
                }
              },
              child: const Text("Simpan"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dashboard Admin")),
      drawer: SideMenu(username: _username),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                const Icon(Icons.people, color: Colors.blue),
                const SizedBox(width: 10),
                Text(
                  "Total Pegawai: ${_userList.length}",
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: _userList.isEmpty
                ? const Center(child: Text("Belum ada data user."))
                : ListView.builder(
                    itemCount: _userList.length,
                    itemBuilder: (context, index) {
                      final user = _userList[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: Colors.blue.shade100,
                            child: Text(user['name'][0].toUpperCase()), 
                          ),
                          title: Text(user['name']),
                          subtitle: Text(user['role']),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => _deleteUser(index),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddUserDialog,
        backgroundColor: Colors.blue,
        child: const Icon(Icons.add),
      ),
    );
  }
}