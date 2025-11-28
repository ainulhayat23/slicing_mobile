import 'package:flutter/material.dart';

class ForumPage extends StatelessWidget {
  final String namaMakul;
  final String namaDosen;

  const ForumPage({
    Key? key,
    required this.namaMakul,
    required this.namaDosen,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.blue.shade700,
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(12),
              bottomRight: Radius.circular(12),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.book, color: Colors.white, size: 40),
              const SizedBox(height: 10),
              Text(
                namaMakul,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                "Dosen: $namaDosen",
                style: const TextStyle(color: Colors.white70, fontSize: 14),
              ),
            ],
          ),
        ),
        Container(
          margin: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: const ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.grey,
              child: Icon(Icons.person, color: Colors.white),
            ),
            title: Text(
              "Umumkan sesuatu kepada kelas Anda",
              style: TextStyle(color: Colors.black54),
            ),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 3)],
          ),
          child: const ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.blue,
              child: Icon(Icons.assignment, color: Colors.white),
            ),
            title: Text(
              "Tugas baru: Tugas 1",
              style: TextStyle(color: Colors.black87),
            ),
            subtitle: Text(
              "Tambahkan komentar kelas",
              style: TextStyle(color: Colors.black54),
            ),
            trailing: Icon(Icons.more_vert, color: Colors.black54),
          ),
        ),
      ]),
    );
  }
}