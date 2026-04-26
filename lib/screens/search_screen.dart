import 'package:flutter/material.dart';
import '../data/food_data.dart';
import '../widgets/food_card.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  List filteredList = foodItems;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBE4EA),

      appBar: AppBar(
        title: const Text('Search'),
        backgroundColor: const Color(0xFFFF8A65),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 🔍 ô search
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: TextField(
                onChanged: (value) {
                  setState(() {
                    filteredList = foodItems
                        .where((item) => item.name
                            .toLowerCase()
                            .contains(value.toLowerCase()))
                        .toList();
                  });
                },
                decoration: const InputDecoration(
                  hintText: 'Tìm kiếm bánh...',
                  border: InputBorder.none,
                  icon: Icon(Icons.search),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // 📋 list
            Expanded(
              child: ListView(
                children: filteredList.map((item) {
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