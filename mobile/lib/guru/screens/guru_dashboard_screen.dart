import 'package:flutter/material.dart';
import 'package:mobile/core/constants.dart';

class GuruDashboardScreen extends StatelessWidget {
  const GuruDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryGreen,
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(20, 50, 20, 30),
            decoration: const BoxDecoration(gradient: kAppGradient),
            child: Column(
              children: const [
                Text('Hi, Bu Chae', style: kHeadlineLarge),
                SizedBox(height: 8),
                Text('Kelas A | Guru', style: TextStyle(color: Colors.white)),
              ],
            ),
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                children: const [
                  _Menu(title: 'Presensi'),
                  _Menu(title: 'Profil Siswa'),
                  _Menu(title: 'Perkembangan'),
                  _Menu(title: 'Laporan Evaluasi'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Menu extends StatelessWidget {
  final String title;
  const _Menu({required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: kCardBackground,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: kPrimaryGreen),
      ),
      child: Center(
        child: Text(title, textAlign: TextAlign.center),
      ),
    );
  }
}
