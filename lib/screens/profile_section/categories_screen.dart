import 'package:flutter/material.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      {
        "title": "Food",
        "icon": Icons.fastfood_rounded,
        "color": const Color(0xFFFFB547),
      },
      {
        "title": "Travel",
        "icon": Icons.flight_takeoff_rounded,
        "color": const Color(0xFF4DA3FF),
      },
      {
        "title": "Shopping",
        "icon": Icons.shopping_bag_outlined,
        "color": const Color(0xFF32C36C),
      },
      {
        "title": "Bills",
        "icon": Icons.receipt_long_outlined,
        "color": const Color(0xFF8B6CF6),
      },
      {
        "title": "Entertainment",
        "icon": Icons.movie_outlined,
        "color": const Color(0xFFFF5D7A),
      },
      {
        "title": "Health",
        "icon": Icons.favorite_border,
        "color": const Color(0xFF35C9A5),
      },
      {
        "title": "Others",
        "icon": Icons.category_outlined,
        "color": const Color(0xFFB8C3D6),
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,

        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.black,
            size: 18,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),

        title: const Text(
          "Categories",
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),

        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.add,
              color: Colors.black,
            ),
          ),
        ],
      ),

      body: ListView.builder(
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final item = categories[index];

          return Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 16,
            ),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: Colors.grey.shade100,
                  width: 1,
                ),
              ),
            ),
            child: Row(
              children: [

                Container(
                  height: 34,
                  width: 34,
                  decoration: BoxDecoration(
                    color: item["color"] as Color,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    item["icon"] as IconData,
                    color: Colors.white,
                    size: 18,
                  ),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: Text(
                    item["title"] as String,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.edit_outlined,
                    color: Colors.grey.shade600,
                    size: 18,
                  ),
                ),

                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.delete_outline,
                    color: Colors.grey.shade600,
                    size: 18,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}