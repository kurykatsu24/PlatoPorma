import 'package:flutter/material.dart';
import '../../widgets/recipe_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> recipes = [
      {
        'title': 'Adobo sa Itlog',
        'category': 'Budget-Friendly',
        'image': 'https://cdn-icons-png.flaticon.com/512/706/706164.png',
        'ingredients': ['egg', 'soy sauce', 'vinegar']
      },
      {
        'title': 'Tuyo Fried Rice',
        'category': 'Quick Meal',
        'image': 'https://cdn-icons-png.flaticon.com/512/706/706134.png',
        'ingredients': ['rice', 'tuyo', 'garlic', 'oil']
      },
      {
        'title': 'Pritong Talong',
        'category': 'Healthy',
        'image': 'https://cdn-icons-png.flaticon.com/512/706/706136.png',
        'ingredients': ['eggplant', 'oil', 'salt']
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'PlatoPorma',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: recipes.length,
          itemBuilder: (context, index) {
            final recipe = recipes[index];
            return RecipeCard(
              title: recipe['title'],
              category: recipe['category'],
              imageUrl: recipe['image'],
              ingredients: recipe['ingredients'],
            );
          },
        ),
      ),
    );
  }
}