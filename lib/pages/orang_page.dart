import 'package:flutter/material.dart';

class OrangPage extends StatelessWidget {
  final String namaDosen;
  final List<String> temanSekelas;

  const OrangPage({
    Key? key,
    required this.namaDosen,
    required this.temanSekelas,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Pengajar',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const Divider(color: Colors.black26),
        ListTile(
          leading: const CircleAvatar(
            backgroundColor: Colors.purple,
            child: Icon(Icons.person, color: Colors.white),
          ),
          title: Text(
            namaDosen,
            style: const TextStyle(color: Colors.black87),
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Teman Sekelas',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const Divider(color: Colors.black26),
        ...temanSekelas.map(
          (nama) => ListTile(
            leading: const CircleAvatar(
              backgroundColor: Colors.blueGrey,
              child: Icon(Icons.person, color: Colors.white),
            ),
            title: Text(nama, style: const TextStyle(color: Colors.black87)),
          ),
        ),
      ],
    );
  }
}