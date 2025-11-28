import 'package:flutter/material.dart';
import 'pages/forum_page.dart';
import 'pages/tugas_page.dart';
import 'pages/orang_page.dart';
import 'package:slicing_mobile/detail_kelas.dart';


class Halaman1 extends StatefulWidget {
  const Halaman1({super.key});

  @override
  State<Halaman1> createState() => _Halaman1State();
}

class _Halaman1State extends State<Halaman1> {
  @override
  List<containertemplate> matakuliah = [
    containertemplate(
      kelas: "B2023",
      nama_makul: "Pemrograman Mobile",
      nama_dosen: "Muh. Rafly Rasyid",
      warna: const Color.fromARGB(255, 236, 25, 226),
    ),
    containertemplate(
      kelas: "B2023",
      nama_makul: "Rekayasa Perangkat Lunak",
      nama_dosen: "Musyrifah",
      warna: const Color(0xFF1E88E5),
    ),
    containertemplate(
      kelas: "A2023",
      nama_makul: "Pemrograman Jaringan",
      nama_dosen: "Adi Heri",
      warna: const Color(0xFFF4511E),
    ),
    containertemplate(
      kelas: "C2023",
      nama_makul: "Komputasi Paralel & Terdistribusi",
      nama_dosen: "Wawan Firgiawan",
      warna: const Color(0xFF43A047),
    ),
    containertemplate(
      kelas: "A2023",
      nama_makul: "Cloud Computing",
      nama_dosen: "Fuad Mansyur",
      warna: const Color.fromARGB(255, 176, 179, 33),
    ),
  ];
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Google Classroom"),
        leading: IconButton(
          onPressed: () {},
          icon: const Icon(Icons.menu, size: 24.0),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10.0),
            child: CircleAvatar(
              backgroundImage: AssetImage('assets/foto saya.jpg'),
              radius: 16,
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.more_vert, size: 24.0),
          ),
        ],
      ),
      body: Stack(
        children: [
          // LANGKAH 3: Gunakan ListView.builder dengan properti reverse: true
          ListView.builder(
            // Inilah kunci utamanya:
            reverse: true,
            padding: const EdgeInsets.all(20.0).copyWith(bottom: 100),
            itemCount: matakuliah.length,
            itemBuilder: (context, index) {
              // Karena list dibalik, kita perlu membangun dari belakang
              // final message = _messages[_messages.length - 1 - index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: GestureDetector(
                  onTap: () {
                    // contoh: pindah ke halaman detail
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailKelasPage(
                          namaMakul: matakuliah[index].nama_makul,
                          namaDosen: matakuliah[index].nama_dosen,
                        ),
                      ),
                    );
                  },
                  child: matakuliah.elementAt(index),
                ),
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Aksi saat tombol tambah ditekan
          // Misalnya nanti buat kelas baru atau tampilkan dialog
        },
        backgroundColor: const Color.fromARGB(255, 25, 39, 25),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(60)),
        child: const Icon(Icons.add, size: 30, color: Colors.white),
      ),
    );
  }
}

class containertemplate extends StatelessWidget {
  final String nama_makul;
  final String kelas;
  final String nama_dosen;
  final Color warna;

  const containertemplate({
    Key? key,
    required this.nama_makul,
    required this.kelas,
    required this.nama_dosen,
    required this.warna,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Align(
      alignment: Alignment.topLeft,
      child: Container(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  nama_makul,
                  style: const TextStyle(fontSize: 25, color: Colors.white),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.more_vert, color: Colors.white),
                ),
              ],
            ),
            Text(
              kelas,
              style: const TextStyle(
                fontWeight: FontWeight.w400,
                color: Colors.white,
              ),
            ),
            Spacer(),
            Text(
              nama_dosen,
              style: const TextStyle(color: Color.fromARGB(179, 0, 0, 0)),
            ),
          ],
        ),
        decoration: BoxDecoration(
          color: warna,
          borderRadius: BorderRadius.circular(10),
        ),
        height: 150,
        width: double.infinity,
      ),
    );
  }
}