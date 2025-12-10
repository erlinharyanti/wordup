import 'package:flutter/material.dart';

class Aktivitas extends StatelessWidget {
  const Aktivitas({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        children: [
          // BAGIAN ATAS
          Stack(
            children: [
              // GAMBAR
              Container(
                width: double.infinity,
                height: 180,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/aktivitas.png"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              // TITLE HIJAU
              Positioned(
                top: 145,
                left: 0,
                right: 0,
                child: Container(
                  height: 65,
                  decoration: const BoxDecoration(
                    color: Color(0xFF0FB2B2),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                  ),
                  child: const Center(
                    child: Text(
                      "Aktivitas",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontFamily: "Poppins",
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),

              // TOMBOL BACK
              Positioned(
                top: 35,
                left: 20,
                child: GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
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

          const SizedBox(height: 30),

          // TEXT SUBTITLE
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 25),
            child: Text(
              "Inilah aktivitas yang biasa kamu lakukan!",
              style: TextStyle(
                color: Color(0xFFFF914D),
                fontSize: 20,
                fontFamily: "Poppins",
                fontWeight: FontWeight.w700,
              ),
            ),
          ),

          const SizedBox(height: 30),

          // GRID KOSAKATA
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            child: Column(
              children: [
                rowItem("Bernyanyi", "Singing"),
                rowItem("Berjalan", "Walking"),
                rowItem("Makan", "Eating"),
                rowItem("Berlari", "Running"),
                rowItem("Mendaki", "Hiking"),
                rowItem("Bersepeda", "Cycleing"),
                rowItem("Membaca", "Reading"),
                rowItem("Menulis", "Writing"),
              ],
            ),
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }

  // ITEM PER BARIS
  Widget rowItem(String indo, String eng) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          aktivitasCard(indo, true),
          aktivitasCard(eng, false),
        ],
      ),
    );
  }

  // CARD KOSAKATA
  Widget aktivitasCard(String text, bool isIndo) {
    return Container(
      width: 160,
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: isIndo ? const Color(0xFFFF914D) : const Color(0xFFFFEBDF),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            color: isIndo ? Colors.white : const Color(0xFFFF914D),
            fontSize: 16,
            fontFamily: "Poppins",
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
