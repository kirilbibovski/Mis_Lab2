import 'package:flutter/material.dart';
import '../models/jadenja.dart';


class JadenjeCard extends StatelessWidget {
  final Jadenje meal;
  final VoidCallback onTap;

  const JadenjeCard({required this.meal, required this.onTap, super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        child: Column(
          children: [
            Image.network(meal.thumbnail, height: 120, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(meal.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}