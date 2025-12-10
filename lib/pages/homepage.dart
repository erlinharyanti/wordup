import 'package:flutter/material.dart';
import 'body.dart';
import 'pekerjaan.dart';
import 'rumah.dart';
import 'aktivitas.dart';
import 'olahraga.dart';
import 'alat_tulis.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../db/database_helper.dart'; // Tambahkan impor DBHelper
import '../widgets/navbar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;
  int? userId;
  String userName = ""; // Variabel untuk menyimpan nama pengguna

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final dbHelper = DBHelper();

    setState(() {
      userId = prefs.getInt('userId');
    });

    if (userId != null) {
      final user = await dbHelper.getUserById(
        userId!,
      ); // Ambil data pengguna dari database
      if (user != null) {
        setState(() {
          userName = user.name; // Simpan nama pengguna
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (userId == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),

      // ======================================================
      //                       BODY
      // ======================================================
      body: HomeContent(
        userName: userName,
      ), // Kirim nama pengguna ke HomeContent
      // ======================================================
      //               BOTTOM NAVIGATION BAR
      // ======================================================
      bottomNavigationBar: Navbar(activeIndex: 0, userId: userId!), // Navbar
    );
  }
}

////////////////////////////////////////////////////////////////
//                    HOME CONTENT SECTION
////////////////////////////////////////////////////////////////

class HomeContent extends StatelessWidget {
  final String userName; // Tambahkan parameter untuk nama pengguna

  const HomeContent({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // HEADER
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 40, 20, 20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFFF914D), Color(0xFFDFF93C)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Text kiri
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Hai, Selamat\nDatang $userName", // Ganti nama pengguna secara dinamis
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const SizedBox(
                      width: 220,
                      child: Text(
                        "Tingkatkan kosakata dan raih level baru dengan latihan setiap hari.",
                        style: TextStyle(fontSize: 12, color: Colors.white),
                      ),
                    ),
                  ],
                ),

                // Ilustrasi kanan
                const SizedBox(
                  height: 90,
                  width: 90,
                  child: Image(image: AssetImage("assets/header.png")),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          // Judul kategori
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              "Pilih kosa kata yang ingin kamu pelajari!",
              style: TextStyle(
                color: Color(0xFFFF914D),
                fontWeight: FontWeight.w700,
                fontSize: 20,
              ),
            ),
          ),

          const SizedBox(height: 5),

          // GRID KATEGORI
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: GridView.builder(
              shrinkWrap: true, // Agar GridView tidak memenuhi seluruh layar
              physics:
                  const NeverScrollableScrollPhysics(), // Nonaktifkan scroll di GridView
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // Jumlah card per baris
                crossAxisSpacing: 15, // Jarak horizontal antar card
                mainAxisSpacing: 15, // Jarak vertikal antar card
                childAspectRatio: 1.1, // Rasio ukuran card
              ),
              itemCount: 6, // Jumlah kategori
              itemBuilder: (context, index) {
                final categories = [
                  {
                    "title": "Anggota Tubuh",
                    "img": "assets/body.png",
                    "page": const Body(),
                  },
                  {
                    "title": "Pekerjaan",
                    "img": "assets/pekerjaan.png",
                    "page": const Pekerjaan(),
                  },
                  {
                    "title": "Rumah",
                    "img": "assets/rumah.png",
                    "page": const Rumah(),
                  },
                  {
                    "title": "Aktivitas",
                    "img": "assets/aktivitas.png",
                    "page": const Aktivitas(),
                  },
                  {
                    "title": "Olahraga",
                    "img": "assets/olahraga.png",
                    "page": const Olahraga(),
                  },
                  {
                    "title": "Alat Tulis",
                    "img": "assets/alat_tulis.png",
                    "page": const AlatTulis(),
                  },
                ];

                final category = categories[index];
                return kategoriCard(
                  context,
                  category["title"] as String,
                  category["img"] as String,
                  category["page"] as Widget,
                );
              },
            ),
          ),

          const SizedBox(height: 100),
        ],
      ),
    );
  }
}

////////////////////////////////////////////////////////////////
//                CARD KATEGORI COMPONENT
////////////////////////////////////////////////////////////////

Widget kategoriCard(
  BuildContext context,
  String title,
  String img,
  Widget page,
) {
  return GestureDetector(
    onTap: () {
      Navigator.push(context, MaterialPageRoute(builder: (context) => page));
    },
    child: Container(
      width: 170,
      height: 160,
      decoration: BoxDecoration(
        color: const Color(0xFF0FB2B2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            child: Image.asset(img, width: 170, height: 100, fit: BoxFit.cover),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: 15,
            ),
          ),
        ],
      ),
    ),
  );
}

////////////////////////////////////////////////////////////////
//                BOTTOM ITEM COMPONENT
////////////////////////////////////////////////////////////////

class BottomItem extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool active;
  final VoidCallback? onTap;

  const BottomItem({
    super.key,
    required this.label,
    required this.icon,
    this.active = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 28, color: active ? Colors.black : Colors.white),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: active
                  ? const Color.fromARGB(255, 255, 255, 255)
                  : Colors.black,
              fontSize: 13,
              fontWeight: FontWeight.w700,
              fontFamily: "Poppins",
            ),
          ),
        ],
      ),
    );
  }
}
