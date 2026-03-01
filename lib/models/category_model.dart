import 'package:flutter/material.dart';

class CategoryModel {
  String id;
  String title;
  String imagePath;
  Color color;

  CategoryModel({
    required this.id,
    required this.title,
    required this.imagePath,
    required this.color,
  });

  static List<CategoryModel> getCategories() {
    return [
      CategoryModel(
        id: 'general',
        title: 'General',
        imagePath: 'assets/general.png',
        color: const Color(0xFF003E90),
      ),
      CategoryModel(
        id: 'business',
        title: 'Business',
        imagePath: 'assets/busniess.png',
        color: const Color(0xFFCF7E48),
      ),
      CategoryModel(
        id: 'sports',
        title: 'Sports',
        imagePath: 'assets/sport.png',
        color: const Color(0xFFC91C22),
      ),
      CategoryModel(
        id: 'health',
        title: 'Health',
        imagePath: 'assets/helth.png',
        color: const Color(0xFFED1E79),
      ),
      CategoryModel(
        id: 'entertainment',
        title: 'Entertainment',
        imagePath: 'assets/entertainment.png',
        color: const Color(0xFF4882CF),
      ),
      CategoryModel(
        id: 'technology',
        title: 'Technology',
        imagePath: 'assets/technology.png',
        color: const Color(0xFF003E90),
      ),
      CategoryModel(
        id: 'science',
        title: 'Science',
        imagePath: 'assets/science.png',
        color: const Color(0xFFF2D352),
      ),
    ];
  }
}
