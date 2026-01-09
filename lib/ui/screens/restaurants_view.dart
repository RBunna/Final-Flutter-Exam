import 'package:final_exam/models/restaurant_comment.dart';
import 'package:final_exam/ui/screens/restaurant_comments_view.dart';
import 'package:final_exam/ui/widgets/chip/restaurant_type_chip.dart';
import 'package:final_exam/ui/widgets/chip/stars_chip.dart';
import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../theme.dart';

class RestaurantsView extends StatefulWidget {
  const RestaurantsView({super.key, required this.restaurants});

  final List<Restaurant> restaurants;

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {
  bool _isKhmer = false;
  @override
  Widget build(BuildContext context) {
    final List<Restaurant> restaurants = _isKhmer
        ? widget.restaurants
              .where((r) => r.type.name.toLowerCase() == 'khmer')
              .toList()
        : widget.restaurants;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),

      body: (restaurants.isNotEmpty)
          ? Column(
              children: [
                Row(
                  children: [
                    Checkbox(
                      value: _isKhmer,
                      onChanged: (bool? change) {
                        if (change != null) {
                          setState(() {
                            _isKhmer = change;
                          });
                        }
                      },
                    ),
                    const Text('Show only Khmer Restaurants'),
                  ],
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: restaurants.length,
                    itemBuilder: (context, index) => GestureDetector(
                      child: RestaurantCard(restaurant: restaurants[index]),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => RestaurantCommentsView(
                              restaurant: restaurants[index],
                              addComment: (RestaurantComment comment) {
                                setState(() {
                                  restaurants[index].comments.add(comment);
                                });
                              },
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            )
          : Center(child: Text('No restaurant available')),
    );
  }
}

class RestaurantCard extends StatelessWidget {
  final Restaurant restaurant;
  const RestaurantCard({super.key, required this.restaurant});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8,
          children: [
            Text(restaurant.name),
            Row(
              spacing: 8,
              children: [
                StarsChip(rating: restaurant.rating),
                RestaurantTypeChip(restaurantType: restaurant.type),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
