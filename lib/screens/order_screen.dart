import 'package:flutter/material.dart';
import '../data/food_data.dart';
import '../widgets/food_card.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBE4EA),

      appBar: AppBar(
        title: const Text('Đơn hàng của bạn'),
        backgroundColor: const Color(0xFFFF8A65),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 🧾 tiêu đề
            Row(
              children: const [
                Icon(Icons.receipt, color: Color(0xFFFF8A65)),
                SizedBox(width: 8),
                Text(
                  'Lịch sử đơn hàng',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4A2040),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // 📦 list
            Expanded(
              child: ListView(
                children: foodItems.map((item) {
                  return FoodCard(
                    item: item,
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        '/detail',
                        arguments: item,
                      );
                    },
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}