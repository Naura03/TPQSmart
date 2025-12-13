import 'package:flutter/material.dart';
import 'package:mobile/core/constants.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({Key? key}) : super(key: key);

  @override
  _AttendanceScreenState createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  DateTime _focusedDay = DateTime(2020, 11, 14); // Sesuai desain
  DateTime? _selectedDay = DateTime(2020, 11, 14); // Sesuai desain

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          _buildHeader(context),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _buildCalendar(),
                  _buildLegend(),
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
              'Presensi',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 40), // Placeholder
        ],
      ),
    );
  }

  Widget _buildCalendar() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: TableCalendar(
        locale: 'id_ID', // Untuk bahasa Indonesia (perlu setup tambahan)
        firstDay: DateTime.utc(2010, 1, 1),
        lastDay: DateTime.utc(2030, 12, 31),
        focusedDay: _focusedDay,
        selectedDayPredicate: (day) {
          return isSameDay(_selectedDay, day);
        },
        onDaySelected: (selectedDay, focusedDay) {
          setState(() {
            _selectedDay = selectedDay;
            _focusedDay = focusedDay;
          });
        },
        // Header (Nama Bulan)
        headerStyle: const HeaderStyle(
          titleCentered: true,
          formatButtonVisible: false, // Sembunyikan tombol format
          titleTextStyle: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        // Styling Kalender
        calendarStyle: CalendarStyle(
          // Styling hari ini
          todayDecoration: BoxDecoration(
            color: kLightGreen.withOpacity(0.3),
            shape: BoxShape.circle,
          ),
          // Styling hari yang dipilih
          selectedDecoration: const BoxDecoration(
            color: kPrimaryGreen,
            shape: BoxShape.circle,
          ),
          selectedTextStyle: const TextStyle(color: Colors.white),
          // Styling hari libur (Sabtu/Minggu)
          weekendTextStyle: TextStyle(color: Colors.grey[600]),
        ),
        // Styling hari (Sa, Sl, Rb...)
        calendarBuilders: CalendarBuilders(
          dowBuilder: (context, day) {
            final text = DateFormat.E('id_ID').format(day);
            return Center(
              child: Text(
                text,
                style: const TextStyle(
                  color: kPrimaryGreen,
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildLegend() {
    // Logic sederhana, jika hari yang dipilih adalah tanggal 14, tampilkan "HADIR"
    bool isPresent = isSameDay(_selectedDay, DateTime(2020, 11, 14));

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Keterangan',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          if (isPresent) // Hanya tampilkan jika hadir
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Container(
                    width: 10,
                    height: 30,
                    color: kRedStatus,
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'HADIR',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: kRedStatus,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      color: kPrimaryGreen,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      _selectedDay!.day.toString(), // Tampilkan tanggal
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )
                ],
              ),
            ),
        ],
      ),
    );
  }
}