import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBE4EA),
      appBar: AppBar(
        title: const Text('Thông tin sinh viên'),
        backgroundColor: const Color(0xFFFF8A65),
      ),
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(24),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
          ),
          child: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 50,
                backgroundColor: Color(0xFFFFD6D9),
                child: Icon(Icons.person, size: 60, color: Color(0xFFFF8A65)),
              ),
              SizedBox(height: 20),
              Text(
                'Nguyễn Thị Thanh',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF4A2040),
                ),
              ),
              SizedBox(height: 8),
              Text(
                'MSSV: 2224802010350',
                style: TextStyle(fontSize: 18, color: Color(0xFF7B5A6A)),
              ),
              SizedBox(height: 8),
              Text(
                'Lớp: D22CNTT04',
                style: TextStyle(fontSize: 18, color: Color(0xFF7B5A6A)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}