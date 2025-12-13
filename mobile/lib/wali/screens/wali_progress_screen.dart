import 'package:flutter/material.dart';
import 'package:mobile/core/constants.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          _buildHeader(context),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  _buildProgressCategory(
                    title: 'TILAWATI',
                    description: 'Tilawati jilid 1 halaman 2-3',
                  ),
                  _buildProgressCategory(
                    title: 'KEMAMPUAN',
                    description: 'Melanjutkan satu halaman selanjutnya',
                  ),
                  _buildProgressCategory(
                    title: 'HAFALAN',
                    description: 'Do\'a ketika akan makan dan Surat An-Nas',
                  ),
                  _buildProgressCategory(
                    title: 'TATA KRAMA',
                    description: 'Tata krama ketika makan dan minum',
                  ),
                  _buildProgressCategory(
                    title: 'CATATAN',
                    description:
                        'Mecca sudah cukup lancar membaca Tilawati halaman 2-3 dan bisa melanjutkan ke halaman berikutnya. Untuk hafalan, diharapkan orang tua dapat mendampingi dengan metode pengulangan (3-5 kali) agar lebih mudah diingat.',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 50, 10, 20),
      decoration: const BoxDecoration(
        gradient: kAppGradient,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          const Expanded(
            child: Text(
              'Perkembangan',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          // Placeholder untuk spasi agar judul di tengah
          const SizedBox(width: 40),
        ],
      ),
    );
  }

  Widget _buildProgressCategory(
      {required String title, required String description}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: kPrimaryGreen,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.black54,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 15),
          const Divider(color: Colors.black12),
        ],
      ),
    );
  }
}