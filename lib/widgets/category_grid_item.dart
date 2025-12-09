import 'package:flutter/material.dart';
import '../models/category.dart';

class CategoryGridItem extends StatelessWidget {
  const CategoryGridItem({
    super.key,
    required this.category,
    required this.onSelectCategory,
  });

  final Category category;
  final void Function() onSelectCategory;

  // Map untuk mapping title ke icon (case insensitive)
  static final Map<String, IconData> _iconMap = {
    'chicken katsu': Icons.restaurant,
    'fried chicken': Icons.fastfood,
    'salad': Icons.eco,
    'beef bulgogi': Icons.restaurant_menu,
    'beef steak': Icons.outdoor_grill,
    'ice water': Icons.water_drop,
    'lemonade': Icons.local_drink,
    'iced tea': Icons.emoji_food_beverage,
  };

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onSelectCategory,
      splashColor: Theme.of(context).primaryColor,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [
              category.color.withOpacity(0.7),
              category.color.withOpacity(0.9),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              _getCategoryIcon(category.title),
              size: 40,
              color: Colors.white,
            ),
            const SizedBox(height: 8),
            Text(
              category.title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getCategoryIcon(String title) {
    // Convert to lowercase and trim whitespace
    final key = title.toLowerCase().trim();

    // Cari di map, jika tidak ditemukan gunakan default
    return _iconMap[key] ?? Icons.fastfood;
  }
}
