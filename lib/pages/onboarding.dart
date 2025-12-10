import 'package:flutter/material.dart';
import 'login.dart'; 

class Onboarding extends StatelessWidget {
  const Onboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      home: const Started(),
    );
  }
}

class Started extends StatelessWidget {
  const Started({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // 🔥 GAMBAR DI TENGAH
              SizedBox(
                height: 350,
                child: Image.asset(
                  'assets/onboard.png',
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 30),

              // 🔥 JUDUL
              const SizedBox(
                width: 270,
                child: Text(
                  'Belajar Bahasa Jadi Lebih Mudah',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFFFF914D),
                    fontSize: 26,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // 🔥 DESKRIPSI
              const SizedBox(
                width: 330,
                child: Text(
                  'Bangun kebiasaan belajar kosa kata baru dengan cara yang interaktif dan menyenangkan.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF696767),
                    fontSize: 16,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // 🔥 BUTTON MULAI → Arahkan ke Login
              GestureDetector(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginPage()),
                  );
                },
                child: Container(
                  width: 330,
                  height: 55,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF914D),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Center(
                    child: Text(
                      'Mulai',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
