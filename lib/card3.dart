import 'package:flutter/material.dart';
import 'package:fooderlich/fooderlich_theme.dart';

class Card3 extends StatelessWidget {
  const Card3({super.key});

  final List<String> tags = const [
    'Healthy',
    'Vegan',
    'Carrots',
    'Greens',
    'Wheat',
    'Pescetarian',
    'Mint',
    'Lemongrass',
    'Salad',
    'Water',
  ];

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(16),
        constraints: const BoxConstraints.expand(
          width: 350,
          height: 450,
        ),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/trends.jpg'),
            fit: BoxFit.cover,
          ),
          borderRadius: BorderRadius.all(Radius.circular(10.0)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔖 Title
            Text(
              'Recipe Trends',
              style: FooderlichTheme.darkTextTheme.titleLarge,
            ),

            const SizedBox(height: 12),

            // 🏷️ Chips
            Wrap(
              spacing: 12, // horizontal space
              runSpacing: 12, // vertical space
              children: tags.map((tag) {
                return Chip(
                  label: Text(tag),
                  backgroundColor: Colors.black.withOpacity(0.6),
                  labelStyle: FooderlichTheme.darkTextTheme.bodyLarge,
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
