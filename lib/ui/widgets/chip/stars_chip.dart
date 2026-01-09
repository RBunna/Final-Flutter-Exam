import 'package:flutter/material.dart';

class StarsChip extends StatelessWidget {
  final double rating;
  const StarsChip({super.key, required this.rating});

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(Icons.star),
      label: Text(rating.toStringAsFixed(1),
      ),
    );
  }
}
