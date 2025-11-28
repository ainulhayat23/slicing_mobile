import 'package:flutter/material.dart';
import 'pages/forum_page.dart';
import 'pages/tugas_page.dart';
import 'pages/orang_page.dart';

class DetailKelasPage extends StatefulWidget {
  final String namaMakul;
  final String namaDosen;

  const DetailKelasPage({
    Key? key,
    required this.namaMakul,
    required this.namaDosen,
  }) : super(key: key);

  @override
  State<DetailKelasPage> createState() => _DetailKelasPageState();
}

class _DetailKelasPageState extends State<DetailKelasPage> {
  int _selectedIndex = 0;

  final List<String> temanSekelas = [
    'Muh. Sugandi',
    'Ahmad Suardi',
    'Muhammad Naufal. N',
    'Armawan',
    'Ayudiah Cinta Putry',
    'Deananda',
    'Ihksan',
  ];

  @override
  Widget build(BuildContext context) {
    final List<Widget> _pages = [
      ForumPage(namaMakul: widget.namaMakul, namaDosen: widget.namaDosen),
      const TugasPage(),
      OrangPage(namaDosen: widget.namaDosen, temanSekelas: temanSekelas),
    ];

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text(widget.namaMakul, style: const TextStyle(color: Colors.black87)),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black87),
        elevation: 1,
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.black45,
        backgroundColor: Colors.white,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.forum), label: 'Forum'),
          BottomNavigationBarItem(icon: Icon(Icons.assignment), label: 'Tugas kelas'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Orang'),
        ],
      ),
    );
  }
}
