import 'package:flutter/material.dart';

class DailyMissionCard extends StatelessWidget {
  const DailyMissionCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const Card(
      elevation: 3,
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Target Hari Ini',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),

            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(
                Icons.check_circle,
                color: Colors.green,
              ),
              title: Text('Belajar TWK 30 Menit'),
            ),

            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(
                Icons.directions_run,
                color: Colors.orange,
              ),
              title: Text('Lari 2.4 KM'),
            ),

            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(
                Icons.quiz,
                color: Colors.blue,
              ),
              title: Text('Latihan TIU 20 Soal'),
            ),
          ],
        ),
      ),
    );
  }
}