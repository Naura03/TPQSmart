import 'package:flutter/material.dart';
import 'package:mobile/core/constants.dart'; // Sesuaikan dengan nama project kamu

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryGreen,
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          // Header hijau
          _buildHeader(context),

          // Konten putih
          Padding(
            padding: const EdgeInsets.only(top: 120.0),
            child: _buildProfileContent(),
          ),

          // Foto profil dan nama (fixed)
          Positioned(
            top: 60,
            left: 0,
            right: 0,
            child: Column(
              children: [
                CircleAvatar(
                  radius: 60,
                  backgroundColor: Colors.white,
                  child: CircleAvatar(
                    radius: 55,
                    backgroundImage:
                        AssetImage('assets/images/profile_arumi.png'),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Arumi Mecca',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // HEADER
  Widget _buildHeader(BuildContext context) {
    return Container(
      height: 160,
      decoration: const BoxDecoration(
        gradient: kAppGradient,
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 0, left: 10.0),
        child: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.of(context).pop(),
            ),
            const Text(
              'Profile',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // KONTEN PUTIH + SCROLLABLE INFO
  Widget _buildProfileContent() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(40),
          topRight: Radius.circular(40),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(25, 160, 25, 30),
        // ↑ padding top besar agar konten mulai di bawah foto & nama
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildProfileInfo(label: 'ID Siswa', value: '01'),
              _buildProfileInfo(label: 'Jenis Kelamin', value: 'Perempuan'),
              _buildProfileInfo(
                label: 'Tanggal Lahir',
                value: 'Magelang, 26 Oktober 2013',
              ),
              _buildProfileInfo(label: 'Umur', value: '12 Tahun'),
              _buildProfileInfo(
                  label: 'Nama Orang Tua', value: 'Rinco Pradesi'),
              _buildProfileInfo(
                  label: 'No. Handphone', value: '08739624354'),
              _buildProfileInfo(
                label: 'Alamat',
                value: 'Armada Park No.2, Magelang, Jawa Tengah',
              ),
            ],
          ),
        ),
      ),
    );
  }

  // INFO ITEM
  Widget _buildProfileInfo({required String label, required String value}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.black54,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            value,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 17,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
