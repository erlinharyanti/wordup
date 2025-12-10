import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wordup/model/xp_service.dart';
import 'selesai_sport.dart';

class PertanyaanSport extends StatefulWidget {
  const PertanyaanSport({super.key});

  @override
  State<PertanyaanSport> createState() => _PertanyaanSportState();
}

class _PertanyaanSportState extends State<PertanyaanSport> {
  String? jawabanDipilih;
  String jawabanBenar = "C";
  bool sudahMenjawab = false;
  int scoreQuiz = 0;
  int? userId;

  @override
  void initState() {
    super.initState();
    _loadUserId(); // Muat userId saat halaman dimulai
  }

  Future<void> _loadUserId() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      userId = prefs.getInt('userId'); // Ambil userId dari SharedPreferences
    });
  }

  void pilihJawaban(String kode) {
    if (sudahMenjawab || userId == null) return;

    setState(() {
      jawabanDipilih = kode;
      sudahMenjawab = true;

      if (kode == jawabanBenar) {
        scoreQuiz = 10;
        XPService.addXP(userId!, 10);
      } else {
        scoreQuiz = 0;
      }
    });
  }

  Color warnaOpsi(String kode) {
    if (!sudahMenjawab) return const Color(0xFF0FB2B2);

    if (kode == jawabanBenar) return Colors.yellow.shade400;

    if (kode == jawabanDipilih && jawabanDipilih != jawabanBenar) {
      return Colors.red.shade400;
    }

    return const Color(0xFF0FB2B2);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Stack(
        children: [
          // =================== ISI UTAMA LAYAR ===================
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 100),

                // ========== Gambar Quiz ==========
                SizedBox(
                  height: 160,
                  child: Image.asset(
                    "assets/quizz.png",
                    fit: BoxFit.contain,
                  ),
                ),

                const SizedBox(height: 10),

                // ========= Judul =========
                const Text(
                  "Latihan Soal",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFFF914D),
                  ),
                ),

                const SizedBox(height: 15),

                // ========= Soal =========
                const Text(
                  "Apa arti kata dari “Badminton” ?",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 25),

                // ========== OPSI ==========
                Expanded(
                  child: GridView.count(
                    crossAxisCount: 2,
                    mainAxisSpacing: 15,
                    crossAxisSpacing: 15,
                    childAspectRatio: 1.2,
                    children: [
                      opsi("A", "Bola Basket"),
                      opsi("B", "Sepak Bola"),
                      opsi("C", "Bulu Tangkis"),
                      opsi("D", "Berenang"),
                    ],
                  ),
                ),

                // ========== Keterangan jawaban ==========
                if (sudahMenjawab)
                  Text(
                    jawabanDipilih == jawabanBenar
                        ? "Jawaban kamu benar"
                        : "Jawaban kamu salah",
                    style: TextStyle(
                      fontSize: 16,
                      color: jawabanDipilih == jawabanBenar
                          ? Colors.green
                          : Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                const SizedBox(height: 10),

                // ========== Tombol Akhiri ==========
                if (sudahMenjawab)
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => SelesaiSport(score: scoreQuiz),
                        ),
                      );
                    },
                    child: Container(
                      width: 150,
                      padding: const EdgeInsets.all(12),
                      margin: const EdgeInsets.only(bottom: 30),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFF914D),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Center(
                        child: Text(
                          "Akhiri",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // =================== TOMBOL BACK (POSITIONED) ===================
          Positioned(
            top: 35,
            left: 20,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFFFF914D),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Icon(
                  Icons.arrow_back,
                  color: Colors.white,
                  size: 26,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget Card Opsi
  Widget opsi(String kode, String teks) {
    return GestureDetector(
      onTap: () => pilihJawaban(kode),
      child: Container(
        decoration: BoxDecoration(
          color: warnaOpsi(kode),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Center(
          child: Text(
            teks,
            style: const TextStyle(
              fontSize: 18,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
