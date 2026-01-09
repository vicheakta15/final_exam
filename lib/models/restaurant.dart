import 'restaurant_comment.dart';
import 'restaurant_type.dart';

class Restaurant {
  final String name;
  final String address;
  final RestaurantType type;
  final List<RestaurantComment> comments;

  Restaurant({
    required this.name,
    required this.address,
    required this.type,
    List<RestaurantComment>? comments,
  }) : comments = comments ?? [];

  double get averageRate {
    if (comments.isEmpty) return 0;
    double total = 0;
    for (var c in comments) {
      total += c.rate;
    }
    return total / comments.length;
  }
}
