import 'package:flutter/material.dart';

class Service {
  final IconData icon;
  final String title;
  final String description;
  final String price;
  final double rating;

  const Service({
    required this.icon,
    required this.title,
    required this.description,
    required this.price,
    required this.rating,
  });
}