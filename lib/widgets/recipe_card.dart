import 'package:flutter/material.dart';

class RecipeCard extends StatelessWidget {
  final String title;
  final String category;
  final String imageUrl;
  final List<String> ingredients;

  const RecipeCard({
    super.key,
    required this.title,
    required this.category,
    required this.imageUrl,
    required this.ingredients,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(imageUrl, width: 80, height: 80, fit: BoxFit.cover),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(category,
                      style: const TextStyle(
                          color: Colors.grey, fontWeight: FontWeight.w500)),
                  const SizedBox(height: 6),
                  Text(
                    "Ingredients: ${ingredients.join(', ')}",
                    style: const TextStyle(fontSize: 12),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}