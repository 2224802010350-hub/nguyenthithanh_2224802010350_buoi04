import 'package:flutter/material.dart';
import '../data/food_data.dart';
import '../widgets/category_item.dart';
import '../widgets/food_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  final List<Widget> pages = const [
    HomeContent(),
    BookmarkPage(),
    CartPage(),
    FavoritePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBE4EA),

      drawer: Drawer(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(top: 60, bottom: 24),
              decoration: const BoxDecoration(
                color: Color(0xFFFF8A65),
              ),
              child: const Column(
                children: [
                  CircleAvatar(
                    radius: 42,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.person,
                      size: 52,
                      color: Color(0xFFFF8A65),
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Nguyễn Thị Thanh',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'MSSV: 2224802010350',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home, color: Color(0xFFFF8A65)),
              title: const Text('Trang chủ'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.person, color: Color(0xFFFF8A65)),
              title: const Text('Thông tin sinh viên'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/profile');
              },
            ),
            ListTile(
              leading: const Icon(Icons.info, color: Color(0xFFFF8A65)),
              title: const Text('Giới thiệu ứng dụng'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/about');
              },
            ),
            ListTile(
              leading: const Icon(Icons.receipt, color: Color(0xFFFF8A65)),
              title: const Text('Đơn hàng'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/order');
              },
            ),
          ],
        ),
      ),

      body: pages[currentIndex],

      bottomNavigationBar: Container(
        height: 78,
        margin: const EdgeInsets.fromLTRB(18, 0, 18, 18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            navItem(0, Icons.home),
            navItem(1, Icons.bookmark_border),
            navItem(2, Icons.shopping_cart_outlined),
            navItem(3, Icons.favorite_border),
          ],
        ),
      ),
    );
  }

  Widget navItem(int index, IconData icon) {
    return GestureDetector(
      onTap: () {
        setState(() {
          currentIndex = index;
        });
      },
      child: Icon(
        icon,
        size: 26,
        color: currentIndex == index
            ? const Color(0xFFFF8A65)
            : Colors.grey,
      ),
    );
  }
}

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
        child: Column(
          children: [
            Row(
              children: [
                Builder(
                  builder: (context) {
                    return IconButton(
                      icon: const Icon(
                        Icons.menu,
                        color: Color(0xFFFF8A65),
                      ),
                      onPressed: () {
                        Scaffold.of(context).openDrawer();
                      },
                    );
                  },
                ),
                const Spacer(),
                const CircleAvatar(
                  radius: 18,
                  backgroundImage: NetworkImage(
                    'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=300',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Container(
  height: 54,
  padding: const EdgeInsets.symmetric(horizontal: 16),
  decoration: BoxDecoration(
    color: const Color(0xFFF4F5F7),
    borderRadius: BorderRadius.circular(30),
  ),
  child: Row(
    children: [
      const Icon(Icons.search, color: Colors.grey),
      const SizedBox(width: 10),

      GestureDetector(
        onTap: () {
          Navigator.pushNamed(context, '/search');
        },
        child: const Text(
          'Pencarian..',
          style: TextStyle(color: Colors.grey),
        ),
      ),
    ],
  ),
),
            const SizedBox(height: 20),
            ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: Image.network(
                foodItems[0].image,
                width: double.infinity,
                height: 170,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 18),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                CategoryItem(
                  icon: Icons.apps,
                  title: 'Semua',
                  isSelected: true,
                ),
                CategoryItem(icon: Icons.store, title: 'Toko'),
                CategoryItem(icon: Icons.cake, title: 'Kue'),
                CategoryItem(icon: Icons.business, title: 'UMKM'),
                CategoryItem(icon: Icons.menu_book, title: 'Resep'),
              ],
            ),
            const SizedBox(height: 20),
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

class BookmarkPage extends StatelessWidget {
  const BookmarkPage({super.key});

  @override
  Widget build(BuildContext context) {
    return _SimplePage(
      icon: Icons.bookmark,
      title: 'Saved Items',
      subtitle: 'Những món bạn đã lưu để xem sau.',
      child: ListView(
        children: foodItems.map((item) {
          return FoodCard(
            item: item,
            onTap: () {
              Navigator.pushNamed(context, '/detail', arguments: item);
            },
          );
        }).toList(),
      ),
    );
  }
}

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final total = foodItems.fold<double>(0, (sum, item) => sum + item.price);

    return _SimplePage(
      icon: Icons.shopping_bag,
      title: 'My Cart',
      subtitle: 'Kiểm tra đơn hàng của bạn trước khi thanh toán.',
      child: Column(
        children: [
          Expanded(
            child: ListView(
              children: foodItems.map((item) {
                return FoodCard(
                  item: item,
                  onTap: () {
                    Navigator.pushNamed(context, '/detail', arguments: item);
                  },
                );
              }).toList(),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(18),
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 14,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Subtotal'),
                    Text('Rp${total.toStringAsFixed(0)}'),
                  ],
                ),
                const SizedBox(height: 10),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Delivery'),
                    Text('Rp10000'),
                  ],
                ),
                const Divider(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Total',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'Rp${(total + 10000).toStringAsFixed(0)}',
                      style: const TextStyle(
                        color: Color(0xFFFF8A65),
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFF8A65),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Thanh toán thành công')),
                      );
                    },
                    child: const Text(
                      'Checkout',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return _SimplePage(
      icon: Icons.favorite,
      title: 'Favorites',
      subtitle: 'Những món bạn yêu thích nhất hôm nay.',
      child: GridView.count(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 0.72,
        children: foodItems.map((item) {
          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(26),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 14,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(26),
                  ),
                  child: Image.network(
                    item.image,
                    width: double.infinity,
                    height: 130,
                    fit: BoxFit.cover,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 12, 12, 6),
                  child: Text(
                    item.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4A2040),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    'Rp${item.price.toStringAsFixed(0)}',
                    style: const TextStyle(
                      color: Color(0xFFFF8A65),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const Spacer(),
                const Padding(
                  padding: EdgeInsets.fromLTRB(12, 0, 12, 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(Icons.star, color: Colors.orange, size: 18),
                      Icon(Icons.favorite, color: Colors.pinkAccent, size: 20),
                    ],
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _SimplePage extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Widget child;

  const _SimplePage({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: const Color(0xFFFF8A65), size: 28),
                const SizedBox(width: 10),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4A2040),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF9E8A95),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(child: child),
          ],
        ),
      ),
    );
  }
}