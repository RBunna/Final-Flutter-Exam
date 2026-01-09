import 'package:final_exam/models/restaurant_type.dart';
import 'package:flutter/material.dart';

class RestaurantTypeChip extends StatelessWidget {
  final RestaurantType restaurantType;
  const RestaurantTypeChip({super.key, required this.restaurantType});

  @override
  Widget build(BuildContext context) {
    return Chip(label: Text(restaurantType.name.toUpperCase()), backgroundColor: restaurantType.color,);
  }
}
