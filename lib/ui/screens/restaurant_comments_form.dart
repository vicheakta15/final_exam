import 'package:flutter/material.dart';
import '../../models/restaurant.dart';
import '../../models/restaurant_comment.dart';

class RestaurantCommentsForm extends StatefulWidget {
  final Restaurant restaurant;

  const RestaurantCommentsForm({super.key, required this.restaurant});

  @override
  State<RestaurantCommentsForm> createState() => _RestaurantCommentsFormState();
}

class _RestaurantCommentsFormState extends State<RestaurantCommentsForm> {
  int rate = 0;
  String feedback = '';
  bool showError = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'How was your dinner?',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),

          DropdownButton<int>(
            isExpanded: true,
            value: rate,
            items: List.generate(
              6,
              (i) => DropdownMenuItem(
                value: i,
                child: Text('$i'),
              ),
            ),
            onChanged: (value) {
              setState(() {
                rate = value!;
              });
            },
          ),

          const SizedBox(height: 20),

          TextField(
            maxLength: 50,
            decoration: InputDecoration(
              labelText: 'Any feedback?',
              border: const UnderlineInputBorder(),
              counterText: '${feedback.length}/50',
              errorText: showError ? 'Enter your feedback' : null,
            ),
            onChanged: (value) {
              feedback = value;
              setState(() {});
            },
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: () {
              if (feedback.isEmpty) {
                setState(() {
                  showError = true;
                });
                return;
              }
              widget.restaurant.comments.add(
                RestaurantComment(feedback: feedback, rate: rate),
              );
              Navigator.pop(context);
            },
            child: const Text('Comment'),
          ),
        ],
      ),
    );
  }
}