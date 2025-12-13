import 'package:flutter/material.dart';
import 'package:mobile/core/constants.dart';
import 'package:mobile/wali/screens/wali_profile_screen.dart';
import 'package:mobile/wali/screens/wali_attendance_screen.dart';
import 'package:mobile/wali/screens/wali_progress_screen.dart';
import 'package:mobile/auth/login_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  Future<void> _showLogoutDialog(BuildContext context) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // User harus tap tombol!
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text(
            'Apakah anda yakin ingin keluar?',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          actionsAlignment: MainAxisAlignment.center,
          actions: <Widget>[
            // Tombol Batal
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: kPrimaryGreen,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text('Batal', style: TextStyle(color: Colors.white)),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            // Tombol Keluar
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.red),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text('Keluar', style: TextStyle(color: Colors.red)),
              onPressed: () {
                // 1. Tutup dialog
                Navigator.of(context).pop();
                
                // 2. INI BAGIAN YANG DIPERBAIKI:
                // Navigasi kembali ke Login Screen dan hapus semua halaman
                // yang ada di belakangnya (seperti Dashboard, Profile, dll).
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                  (Route<dynamic> route) => false, // Hapus semua route
                );
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20.0),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 1.1,
                children: [
                  _buildGridItem(
                    context,
                    imagePath: 'assets/images/icon_profil.png',
                    title: 'Profil Siswa',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => ProfileScreen()),
                      );
                    },
                  ),
                  _buildGridItem(
                    context,
                    imagePath: 'assets/images/icon_presensi.png',
                    title: 'Presensi',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => AttendanceScreen()),
                      );
                    },
                  ),
                  _buildGridItem(
                    context,
                    imagePath: 'assets/images/icon_perkembangan.png',
                    title: 'Perkembangan',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => ProgressScreen()),
                      );
                    },
                  ),
                  _buildGridItem(
                    context,
                    // Mengganti 'Logout.png' ke nama placeholder standar kita
                    imagePath: 'assets/images/Logout.png', 
                    title: 'Keluar',
                    isHighlighted: true,
                    onTap: () {
                      _showLogoutDialog(context);
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 50, 20, 30),
      decoration: const BoxDecoration(
        gradient: kAppGradient,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Hi, Ibu Desi',
                style: kHeadlineLarge,
              ),
              const SizedBox(height: 5),
              const Text(
                'Kelas 1 | Rinco Mecca',
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
              const SizedBox(height: 10),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  '2025-2026',
                  style: TextStyle(
                      color: kPrimaryGreen, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          CircleAvatar(
            radius: 30,
            backgroundImage:
                // Mengganti .jpg ke .png agar konsisten
                AssetImage('assets/images/profile_ibu_desi.jpg'),
          ),
        ],
      ),
    );
  }

  Widget _buildGridItem(
    BuildContext context, {
    required String imagePath,
    required String title,
    required VoidCallback onTap,
    bool isHighlighted = false,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          color:
              isHighlighted ? kAccentYellow.withOpacity(0.2) : kCardBackground,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isHighlighted ? kAccentYellow : Colors.grey.shade200,
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              imagePath,
              width: 60,
              height: 60,
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}