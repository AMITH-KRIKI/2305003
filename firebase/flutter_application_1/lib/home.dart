import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'signin.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _auth = FirebaseAuth.instance;
  final _db = FirebaseFirestore.instance;
  final _nameController = TextEditingController();

  Future<void> _addData() async {
    if (_nameController.text.trim().isEmpty) return;
    await _db.collection('users').add({
      'name': _nameController.text.trim(),
      'email': _auth.currentUser!.email,
      'createdAt': Timestamp.now(),
    });
    print('Data added: ${_nameController.text.trim()}');
    _nameController.clear();
  }

  Future<void> _deleteData(String docId, String name) async {
    await _db.collection('users').doc(docId).delete();
    print('Data deleted: $name');
  }

  Future<void> _signOut() async {
    print('User signed out: ${_auth.currentUser!.email}');
    await _auth.signOut();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const SignInPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = _auth.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _signOut,
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text('Welcome: ${user?.email ?? ""}'),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: 'Enter name',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _addData,
                  child: const Text('Add'),
                ),
              ],
            ),
            const SizedBox(height: 20),

            const Text('Users from Firestore:',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: _db.collection('users').snapshots(),
                builder: (ctx, snap) {
                  if (snap.connectionState == ConnectionState.waiting) {
                    return const CircularProgressIndicator();
                  }
                  if (!snap.hasData || snap.data!.docs.isEmpty) {
                    return const Text('No data yet.');
                  }
                  final docs = snap.data!.docs;
                  return ListView.builder(
                    itemCount: docs.length,
                    itemBuilder: (ctx, i) {
                      final data = docs[i].data() as Map<String, dynamic>;
                      final docId = docs[i].id;
                      final name = data['name'] ?? '';
                      print('User ${i + 1}: $name - ${data['email']}');
                      return ListTile(
                        leading: const Icon(Icons.person),
                        title: Text(name),
                        subtitle: Text(data['email'] ?? ''),
                        trailing: ElevatedButton(
                          onPressed: () => _deleteData(docId, name),
                          child: const Text('Delete'),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}