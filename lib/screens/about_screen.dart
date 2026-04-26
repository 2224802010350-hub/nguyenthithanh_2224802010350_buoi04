import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBE4EA),
      appBar: AppBar(
        title: const Text('Giới thiệu ứng dụng'),
        backgroundColor: const Color(0xFFFF8A65),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Bakery App',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF4A2040),
                ),
              ),
              SizedBox(height: 16),
              Text(
                'Đây là ứng dụng bán bánh được xây dựng bằng Flutter.',
                style: TextStyle(fontSize: 17, color: Color(0xFF7B5A6A)),
              ),
              SizedBox(height: 12),
              Text(
                'Ứng dụng có Home, Detail, Bookmark, Cart, Favorite, Profile và About.',
                style: TextStyle(fontSize: 17, color: Color(0xFF7B5A6A)),
              ),
              SizedBox(height: 12),
              Text(
                'Bài lab sử dụng Navigator, Named Routes, Bottom Navigation, Drawer và truyền dữ liệu giữa các màn hình.',
                style: TextStyle(fontSize: 17, color: Color(0xFF7B5A6A)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}