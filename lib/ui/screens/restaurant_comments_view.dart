import 'package:flutter/material.dart';
import '../../models/restaurant.dart';
import '../widgets/chip/restaurant_type_chip.dart';
import '../widgets/chip/stars_chip.dart';
import 'restaurant_comments_form.dart';
import '../theme.dart'; 

class RestaurantCommentsView extends StatefulWidget {
  final Restaurant restaurant;

  const RestaurantCommentsView({super.key, required this.restaurant});

  @override
  State<RestaurantCommentsView> createState() => _RestaurantCommentsViewState();
}

class _RestaurantCommentsViewState extends State<RestaurantCommentsView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main, 
        title: Text(widget.restaurant.name),
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (_) => RestaurantCommentsForm(restaurant: widget.restaurant),
          );
          setState(() {}); 
        },
      ),
      body: Column(
        children: [
          
          ListTile(
            title: Text(
              widget.restaurant.name,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            subtitle: Text(widget.restaurant.address),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                RestaurantTypeChip(type: widget.restaurant.type),
                const SizedBox(width: 8),
                StarsChip(rate: widget.restaurant.averageRate),
              ],
            ),
          ),

          const Divider(height: 1),

          Expanded(
            child: ListView.builder(
              itemCount: widget.restaurant.comments.length,
              itemBuilder: (context, index) {
                final comment = widget.restaurant.comments[index];
                return ListTile(
                  title: Text(comment.feedback),
                  trailing: StarsChip(rate: comment.rate.toDouble()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}