import 'package:final_exam/models/restaurant.dart';
import 'package:final_exam/models/restaurant_comment.dart';
import 'package:final_exam/ui/screens/restaurant_comments_form.dart';
import 'package:final_exam/ui/theme.dart';
import 'package:final_exam/ui/widgets/chip/restaurant_type_chip.dart';
import 'package:final_exam/ui/widgets/chip/stars_chip.dart';
import 'package:flutter/material.dart';

class RestaurantCommentsView extends StatefulWidget {
  final Restaurant restaurant;
  final Function(RestaurantComment comment) addComment;
  const RestaurantCommentsView({
    super.key,
    required this.restaurant,
    required this.addComment,
  });

  @override
  State<RestaurantCommentsView> createState() => _RestaurantCommentsViewState();
}

class _RestaurantCommentsViewState extends State<RestaurantCommentsView> {
  void onAddClicked() async {
    RestaurantComment? comment = await showModalBottomSheet<RestaurantComment>(
      isScrollControlled: false,
      context: context,
      builder: (c) => Center(child: RestaurantCommentsForm()),
    );

    if (comment != null) {
      setState(() {
        widget.addComment(comment);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Container(
            color: AppColors.main,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Text(widget.restaurant.name, style: TextStyle(fontSize: 32)),
                  Text(widget.restaurant.address),
                  Row(
                    spacing: 8,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      RestaurantTypeChip(
                        restaurantType: widget.restaurant.type,
                      ),
                      StarsChip(rating: widget.restaurant.rating),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: (widget.restaurant.comments.isNotEmpty)
                ? ListView.builder(
                    itemCount: widget.restaurant.comments.length,
                    itemBuilder: (context, index) => Container(
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: Colors.grey.shade300),
                      margin: const EdgeInsets.all(8.0),
                      child: ListTile(
                        title: Text(widget.restaurant.comments[index].feedback),
                        trailing: Text(
                          widget.restaurant.comments[index].stars.toString(),
                        ),
                      ),
                    ),
                  )
                : Center(child: Text('Restaurant has no comment')),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: onAddClicked,
        child: Icon(Icons.add),
      ),
    );
  }
}
