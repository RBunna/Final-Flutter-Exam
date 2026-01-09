import 'restaurant_type.dart';
import 'restaurant_comment.dart';

class Restaurant {
  final String name;
  final String address;
  final RestaurantType type;
  final List<RestaurantComment> comments;

  Restaurant({
    required this.name,
    required this.address,
    required this.comments,
    required this.type,
  });

  double get rating {
    if (comments.isEmpty) {
      return 0;
    }
    int totalStar = comments.fold<int>(
      0,
      (previousValue, element) => previousValue + element.stars,
    );
    return totalStar / comments.length;
  }
}
