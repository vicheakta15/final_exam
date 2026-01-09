import 'package:flutter/material.dart';
import '../../models/restaurant.dart';
import '../../models/restaurant_type.dart';
import '../widgets/chip/restaurant_type_chip.dart';
import '../widgets/chip/stars_chip.dart';
import 'restaurant_comments_view.dart';
import '../theme.dart';

class RestaurantsView extends StatefulWidget {
  const RestaurantsView({super.key, required this.restaurants});
  final List<Restaurant> restaurants;

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {
  bool onlyKhmer = false;

  @override
  Widget build(BuildContext context) {
    List<Restaurant> restaurants = onlyKhmer
        ? widget.restaurants
            .where((r) => r.type == RestaurantType.KHMER)
            .toList()
        : widget.restaurants;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),
      body: Column(
        children: [
          Row(
            children: [
              Checkbox(
                value: onlyKhmer,
                onChanged: (value) {
                  setState(() {
                    onlyKhmer = value!;
                  });
                },
              ),
              const Text('Only Khmer restaurants'),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemCount: restaurants.length,
              itemBuilder: (context, index) {
                final restaurant = restaurants[index];

                return ListTile(
                  title: Text(restaurant.name),
                  subtitle: Text(restaurant.address),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      RestaurantTypeChip(type: restaurant.type),
                      const SizedBox(width: 6),
                      StarsChip(rate: restaurant.averageRate),
                    ],
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => RestaurantCommentsView(
                          restaurant: restaurant,
                        ),
                      ),
                    ).then((_) {
                      setState(() {});
                    });
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

