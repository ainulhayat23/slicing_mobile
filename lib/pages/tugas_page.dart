import 'package:flutter/material.dart';

class TugasPage extends StatelessWidget {
  const TugasPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 3)],
          ),
          child: const ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.blueGrey,
              child: Icon(Icons.assignment, color: Colors.white),
            ),
            title: Text(
              "Tugas 1",
              style: TextStyle(color: Colors.black87),
            ),
            subtitle: Text(
              "Batas waktu: 10 Oktober, 23.59",
              style: TextStyle(color: Colors.black54),
            ),
            trailing: Text(
              "Diserahkan",
              style: TextStyle(color: Colors.green),
            ),
          ),
        ),
      ],
    );
  }
}