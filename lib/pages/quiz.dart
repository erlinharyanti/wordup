import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../widgets/navbar.dart'; // Gunakan navbar terpisah
import '../model/xp_service.dart'; // Tambahkan impor untuk XPService
import 'pertanyaanbody.dart'; // Tambahkan file untuk PertanyaanBody
import 'pertanyaanwork.dart'; // Tambahkan file untuk PertanyaanWork
import 'pertanyaanhome.dart'; // Tambahkan file untuk PertanyaanHome
import 'pertanyaanact.dart'; // Tambahkan file untuk PertanyaanAct
import 'pertanyaansport.dart'; // Tambahkan file untuk PertanyaanSport
import 'pertanyaanpaper.dart'; // Tambahkan file untuk PertanyaanPaper

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int? userId;
  int totalXP = 0;

  @override
  void initState() {
    super.initState();
    _loadUserId();
  }

  Future<void> _loadUserId() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      userId = prefs.getInt('userId'); // Ambil userId dari SharedPreferences
    });
    if (userId != null) {
      await _loadXP();
    }
  }

  Future<void> _loadXP() async {
    if (userId != null) {
      int xp = await XPService.getXP(userId!);
      setState(() {
        totalXP = xp;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (userId == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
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
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Game QUIZ",
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 6),
                      SizedBox(
                        width: 220,
                        child: Text(
                          "Yukk tingkatkan kemampuanmu dan raih level tiap saat!",
                          style: TextStyle(fontSize: 12, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 90,
                    width: 90,
                    child: Image(image: AssetImage("assets/game.png")),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // TOTAL XP
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: 14,
                  horizontal: 18,
                ),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF0FB2B2), Color(0xFF4EE2C0)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.star_rounded,
                          color: Color(0xFFFFC107),
                          size: 22,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Total XP Kamu",
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          "$totalXP XP",
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Asah kemampuanmu dengan bermain game quiz!",
                style: TextStyle(
                  color: Color(0xFFFF914D),
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                ),
              ),
            ),

            const SizedBox(height: 10),

            // LIST KATEGORI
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
                      "page": const PertanyaanBody(),
                    },
                    {
                      "title": "Pekerjaan",
                      "img": "assets/pekerjaan.png",
                      "page": const PertanyaanWork(),
                    },
                    {
                      "title": "Rumah",
                      "img": "assets/rumah.png",
                      "page": const PertanyaanHome(),
                    },
                    {
                      "title": "Aktivitas",
                      "img": "assets/aktivitas.png",
                      "page": const PertanyaanAct(),
                    },
                    {
                      "title": "Olahraga",
                      "img": "assets/olahraga.png",
                      "page": const PertanyaanSport(),
                    },
                    {
                      "title": "Alat Tulis",
                      "img": "assets/alat_tulis.png",
                      "page": const PertanyaanPaper(),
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
      ),
      bottomNavigationBar: Navbar(activeIndex: 1, userId: userId!),
    );
  }
}

//////////////////////////////////////////////////////////////
//              QUIZ CONTENT SECTION
//////////////////////////////////////////////////////////////

class QuizContent extends StatefulWidget {
  final int userId; // Tambahkan userId sebagai parameter

  const QuizContent({super.key, required this.userId});

  @override
  State<QuizContent> createState() => _QuizContentState();
}

class _QuizContentState extends State<QuizContent> {
  int totalXP = 0;

  @override
  void initState() {
    super.initState();
    loadXP();
  }

  Future<void> loadXP() async {
    int xp = await XPService.getXP(widget.userId); // Tambahkan userId di sini
    setState(() {
      totalXP = xp;
    });
  }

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
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Game QUIZ",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 6),
                    SizedBox(
                      width: 220,
                      child: Text(
                        "Yukk tingkatkan kemampuanmu dan raih level tiap saat!",
                        style: TextStyle(fontSize: 12, color: Colors.white),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 90,
                  width: 90,
                  child: Image(image: AssetImage("assets/game.png")),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          // TOTAL XP
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF0FB2B2), Color(0xFF4EE2C0)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.star_rounded,
                        color: Color(0xFFFFC107),
                        size: 22,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Total XP Kamu",
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        "$totalXP XP",
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }
}

//////////////////////////////////////////////////////////////
//                CARD KATEGORI COMPONENT
//////////////////////////////////////////////////////////////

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
