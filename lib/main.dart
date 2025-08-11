import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quiz 1 Suharja',
      theme: ThemeData(primarySwatch: Colors.teal, fontFamily: 'Arial'),
      home: QuizScreen(),
    );
  }
}

class QuizScreen extends StatelessWidget {
  final List<String> jawaban = [
    "Flutter dan Dart adalah dua hal yang berbeda namun saling berkaitan dalam pengembangan aplikasi. Dart adalah bahasa pemrograman yang digunakan untuk menulis kode dalam Flutter, sementara Flutter adalah framework UI sumber terbuka yang memanfaatkan Dart untuk membangun aplikasi lintas platform (mobile, web, dan desktop).",
    "Flutter adalah kerangka kerja (framework) pengembangan aplikasi lintas platform yang dikembangkan oleh Google. Sejarah Flutter dimulai pada tahun 2015 dengan nama 'Sky' dan ditujukan untuk menjalankan aplikasi di sistem operasi Android. Flutter secara resmi diperkenalkan pada konferensi Dart Developer Summit tahun 2015, dengan tujuan utama dapat merender aplikasi pada kecepatan 120 frame per detik.",
    "Dalam Flutter, beberapa komponen layout yang sering digunakan antara lain Container untuk membungkus widget dengan pengaturan ukuran, warna, dan dekorasi; Row dan Column untuk menyusun widget secara horizontal atau vertikal; Stack untuk menumpuk widget di atas satu sama lain; ListView untuk menampilkan daftar yang dapat di-scroll; GridView untuk membuat tata letak berbentuk grid; Expanded untuk mengisi ruang kosong secara proporsional dalam Row/Column; serta SizedBox untuk memberi jarak atau ukuran tetap pada widget. Masing-masing komponen ini digunakan untuk mengatur posisi, ukuran, dan tampilan elemen UI agar lebih rapi dan responsif",
    "Elemen child pada ListView dapat berupa berbagai widget seperti Text untuk menampilkan teks, ListTile untuk item daftar lengkap dengan ikon dan subtitle, Container untuk blok dengan ukuran/warna tertentu, Card untuk tampilan bergaya kartu, Image untuk gambar, Icon untuk ikon, maupun custom widget yang berisi kombinasi beberapa widget sesuai kebutuhan",
    "Saat merancang aplikasi mobile, desainer perlu memperhatikan kemudahan penggunaan, tampilan yang menarik dan konsisten, responsif di berbagai ukuran layar, mudah diakses oleh semua pengguna, memiliki urutan informasi yang jelas, serta efisien sehingga pengguna dapat mencapai tujuan dengan cepat",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
          'Quiz 1 TI122K1',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
        ),
        backgroundColor: Colors.teal,
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Info
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Mata Kuliah: Mobile Programming TI122K1",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text("NIM: 202211032"),
                    Text("Nama: Suharja"),
                    Text("Kelas: TI12K1"),
                  ],
                ),
              ),
              SizedBox(height: 20),

              // List Jawaban
              ListView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: jawaban.length,
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.teal,
                            child: Text(
                              "${index + 1}",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              jawaban[index],
                              style: TextStyle(fontSize: 15, height: 1.4),
                              textAlign: TextAlign.justify,
                              softWrap: true,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
