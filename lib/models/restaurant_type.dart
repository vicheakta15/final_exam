import 'package:flutter/material.dart';

enum RestaurantType {
  STREETFOOD(color: Color.fromARGB(255, 243, 212, 33)),
  FRENCH(color: Colors.blue),
  ITALIAN(color: Color.fromARGB(255, 50, 190, 22)),
  MEXICAN(color: Color.fromARGB(171, 187, 59, 27)),
  KHMER(color: Color.fromARGB(255, 58, 206, 193));

  final Color color;

  const RestaurantType({required this.color});
}
