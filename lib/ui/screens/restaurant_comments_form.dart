import 'package:final_exam/models/restaurant_comment.dart';
import 'package:flutter/material.dart';

class RestaurantCommentsForm extends StatefulWidget {
  const RestaurantCommentsForm({super.key});

  @override
  State<RestaurantCommentsForm> createState() => _RestaurantCommentsFormState();
}

class _RestaurantCommentsFormState extends State<RestaurantCommentsForm> {
  final _formKey = GlobalKey<FormState>();
  int _selectedStar = 0;
  final _feedbackEditingController = TextEditingController(
    text: 'Any feedback?',
  );

  @override
  void dispose() {
    super.dispose();

    _feedbackEditingController.dispose();
  }

  void starPress(int index) {
    if (index == _selectedStar) {
      _selectedStar = 0;
    } else {
      _selectedStar = index;
    }
    setState(() {});
  }

  Color starColor(int index) {
    return index <= _selectedStar ? Colors.yellow : Colors.grey;
  }

  void comment() {
    if (_formKey.currentState!.validate()) {
      RestaurantComment newComment = RestaurantComment(
        _selectedStar,
        _feedbackEditingController.text,
      );
      Navigator.pop<RestaurantComment>(context, newComment);
    }
  }

  String? validateComment(String? value) {
    if (value == null || value.isEmpty) {
      return "Cannot be empty";
    } else if (value.length > 50) {
      return "Exceed 50 characters limit";
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            DropdownButtonFormField<int>(
              initialValue: _selectedStar,
              items: List.generate(6, (int i) => i)
                  .map(
                    (e) =>
                        DropdownMenuItem(value: e, child: Text(e.toString())),
                  )
                  .toList(),
              onChanged: (int? i) => {
                if (i != null)
                  {
                    setState(() {
                      _selectedStar = i;
                    }),
                  },
              },
            ),
            Column(
              children: [
                Text('How was your dinner?'),
                Row(
                  children: [
                    for (int i = 1; i <= 5; i++)
                      IconButton(
                        onPressed: () {
                          starPress(i);
                        },
                        icon: Icon(Icons.star, color: starColor(i)),
                      ),
                  ],
                ),
              ],
            ),
            TextFormField(
              validator: validateComment,
              controller: _feedbackEditingController,
              decoration: const InputDecoration(label: Text('Feedback')),
              maxLength: 50,
            ),
            TextButton(onPressed: comment, child: const Text('Comment')),
          ],
        ),
      ),
    );
  }
}
