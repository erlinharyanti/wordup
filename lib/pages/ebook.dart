import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'ebook_viewer.dart';
import '../widgets/navbar.dart';

class EbookPage extends StatefulWidget {
  const EbookPage({super.key});

  @override
  State<EbookPage> createState() => _EbookPageState();
}

class _EbookPageState extends State<EbookPage> {
  int? userId;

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
  }

  @override
  Widget build(BuildContext context) {
    if (userId == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: Colors.white,

      // ================= BODY =================
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ================= HEADER =================
            Stack(
              children: [
                Container(
                  width: double.infinity,
                  height: 160,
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
                  padding: const EdgeInsets.all(20),
                  alignment: Alignment.bottomLeft,
                  child: const Text(
                    "E-Book Bahasa Inggris Menarik",
                    style: TextStyle(
                      fontSize: 25,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                Positioned(
                  right: 20,
                  top: 20,
                  child: SizedBox(
                    height: 90,
                    width: 90,
                    child: Image.asset("assets/book.png"),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // ================= ROW 1 =================
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                bookCard(
                  "assets/book1.png",
                  "Sprinter",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const EbookViewer(
                          pdfPath: "assets/ebook/Sprinter.pdf",
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(width: 15),
                bookCard(
                  "assets/book2.png",
                  "Ranger",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const EbookViewer(
                          pdfPath: "assets/ebook/Ranger.pdf",
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),

            const SizedBox(height: 20),

            // ================= ROW 2 =================
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                bookCard(
                  "assets/book3.png",
                  "Bupeng",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const EbookViewer(
                          pdfPath: "assets/ebook/Bupeng.pdf",
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(width: 15),
                bookCard(
                  "assets/book4.png",
                  "English",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const EbookViewer(
                          pdfPath: "assets/ebook/English.pdf",
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),

            const SizedBox(height: 100),
          ],
        ),
      ),

      // ================= BOTTOM NAVIGATION =================
      bottomNavigationBar: Navbar(
        activeIndex: 2, // Menandai bahwa halaman Ebook sedang aktif
        userId: userId!, // Kirim userId yang valid ke Navbar
      ),
    );
  }

  // ================= BOOK CARD =================
  Widget bookCard(String img, String title, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 160,
        height: 260,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
        ),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
              child: Image.asset(
                img,
                width: 160,
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: const BoxDecoration(
                color: Color(0xFF32BEA6),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(12),
                ),
              ),
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(0xFFDFF93C),
                  fontSize: 18,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
