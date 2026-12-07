import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _todoController = TextEditingController();
  final _auth = FirebaseAuth.instance;
  final _firestore = FirebaseFirestore.instance;

  void _tambahTugas() {
    final user = _auth.currentUser;

    if (user != null && _todoController.text.trim().isNotEmpty) {
      _firestore
          .collection('users')
          .doc(user.uid)
          .collection('todos')
          .add({
        'task': _todoController.text.trim(),
        'isDone': false,
        'createdAt': Timestamp.now(),
      });

      _todoController.clear();
    }
  }

  void _ubahStatus(DocumentSnapshot doc, bool? nilai) {
    doc.reference.update({'isDone': nilai ?? false});
  }

  void _hapusTugas(DocumentSnapshot doc) {
    doc.reference.delete();
  }

  @override
  void dispose() {
    _todoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = _auth.currentUser!;
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.assignment),
        title: const Text('Daftar Tugas Anda'),
        actions: [
          IconButton(
            onPressed: () => _auth.signOut(),
            icon: const Icon(Icons.logout, color: Colors.red),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.blue,
              ),
              child: const ListTile(
                leading: Icon(Icons.assignment, size: 30),
                title: Text(
                  'Kelola Tugasmu',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                subtitle: Text('Catat Supaya Inget Tugas Anda'),
              ),
            ),
            const SizedBox(height: 10),
            Card(
              color: Colors.blue,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _todoController,
                        decoration: const InputDecoration(
                          hintText: 'Masukkan Tugas Anda',
                          border: InputBorder.none,
                          prefixIcon: Icon(Icons.edit, size: 25),
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: _tambahTugas,
                      icon: const Icon(Icons.add_circle, size: 25),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 15),
            const Text('Daftar Tugas', style: TextStyle(fontSize: 30)),
            const SizedBox(height: 15),
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: _firestore
                    .collection('users')
                    .doc(user.uid)
                    .collection('todos')
                    .orderBy('createdAt', descending: true)
                    .snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return const Center(child: Text('Belum Ada Tugas'));
                  }
                  final docs = snapshot.data!.docs;
                  return ListView.builder(
                    itemCount: docs.length,
                    itemBuilder: (context, index) {
                      final doc = docs[index];
                      final data = doc.data() as Map<String, dynamic>;
                      final selesai = data['isDone'] ?? false;

                      return Card(
                        child: ListTile(
                          leading: Checkbox(
                            value: selesai,
                            onChanged: (nilai) => _ubahStatus(doc, nilai),
                          ),
                          title: Text(
                            data['task'],
                            style: TextStyle(
                              decoration: selesai
                                  ? TextDecoration.lineThrough
                                  : null,
                              color: selesai ? Colors.grey : null,
                            ),
                          ),
                          trailing: IconButton(
                            onPressed: () => _hapusTugas(doc),
                            icon: const Icon(Icons.delete, color: Colors.red),
                          ),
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