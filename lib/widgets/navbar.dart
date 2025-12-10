import 'package:flutter/material.dart';
import '../pages/homepage.dart';
import '../pages/quiz.dart';
import '../pages/ebook.dart';
import '../pages/profile.dart';

class Navbar extends StatelessWidget {
  final int activeIndex; // Indeks halaman yang aktif
  final int userId; // ID pengguna untuk navigasi ke ProfilePage

  const Navbar({super.key, required this.activeIndex, required this.userId});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: const BoxDecoration(
        color: Color(0xFFFF914D), // Warna background navbar
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(
            context,
            label: "Beranda",
            icon: Icons.home,
            isActive: activeIndex == 0,
            onTap: () {
              if (activeIndex != 0) {
                Navigator.push(
                  //
                  context,
                  MaterialPageRoute(builder: (_) => const HomePage()),
                );
              }
            },
          ),
          _buildNavItem(
            context,
            label: "Quiz",
            icon: Icons.quiz,
            isActive: activeIndex == 1,
            onTap: () {
              if (activeIndex != 1) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const QuizPage()),
                );
              }
            },
          ),
          _buildNavItem(
            context,
            label: "E-Book",
            icon: Icons.book,
            isActive: activeIndex == 2,
            onTap: () {
              if (activeIndex != 2) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const EbookPage()),
                );
              }
            },
          ),
          _buildNavItem(
            context,
            label: "Profile",
            icon: Icons.person,
            isActive: activeIndex == 3,
            onTap: () {
              if (activeIndex != 3) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        ProfilePage(userId: userId), // Kirim userId yang valid
                  ),
                );
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context, {
    required String label,
    required IconData icon,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: isActive ? Colors.white : Colors.black),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: isActive ? Colors.white : Colors.black,
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
