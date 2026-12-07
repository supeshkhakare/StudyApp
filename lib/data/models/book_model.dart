import 'package:flutter/material.dart';

class BookModel {
  final String id;
  final String title;
  final String author;
  final String description;
  final String? coverImageUrl;
  final String category;
  final Color fallbackColor;

  const BookModel({
    required this.id,
    required this.title,
    required this.author,
    required this.description,
    this.coverImageUrl,
    required this.category,
    required this.fallbackColor,
  });
}
