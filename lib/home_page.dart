import 'package:flutter/material.dart';
import 'next_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: const Text('Perpustakaan Digital'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // GAMBAR
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                'assets/perpustakaan.jpeg',
                width: 300,
                height: 150,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 30),

            kategoriButton(
              context,
              'Fiksi & Novel',
            ),

            kategoriButton(
              context,
              'Teknologi & IT',
            ),

            kategoriButton(
              context,
              'Sains & Matematika',
            ),

            kategoriButton(
              context,
              'Sejarah Dunia',
            ),
          ],
        ),
      ),
    );
  }

  Widget kategoriButton(
      BuildContext context,
      String title,
      ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: SizedBox(
        width: 250,

        child: ElevatedButton(
          onPressed: () {

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const NextPage(),
              ),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFF3E8FF),
            foregroundColor: Colors.purple,
            padding: const EdgeInsets.symmetric(
              vertical: 15,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}