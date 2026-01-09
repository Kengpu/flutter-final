// Widget to disaply a restaurant type chip
import 'package:flutter/material.dart';
import 'package:finalexam/models/restaurant_type.dart';
import "package:finalexam/models/restaurant.dart";

class RestaurantTypeChip extends StatelessWidget {
  final Restaurant restaurant;
  final RestaurantType restaurantTypeChip;
  const RestaurantTypeChip({super.key, required this.restaurantTypeChip , required this.restaurant});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 10,
      children: [
        Chip(
          avatar: Icon(Icons.star_border_outlined),
          label: Text(
            restaurant.rating.toString(),
            style: TextStyle(
              color: Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Chip(
          backgroundColor: restaurantTypeChip.color,
          label: Text(
            restaurantTypeChip.name.toString(),
            style: TextStyle(
              fontSize: 18,
              color: Colors.black,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
