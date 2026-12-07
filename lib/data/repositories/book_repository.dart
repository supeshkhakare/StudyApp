import 'package:flutter/material.dart';
import '../../data/models/book_model.dart';

/// Static repository of sample CRT study resources books matching the design reference.
class BookRepository {
  BookRepository._();

  static const List<BookModel> sampleBooks = [
    BookModel(
      id: 'quant_rs',
      title: 'Quantitative Aptitude',
      author: 'R. S. Aggarwal',
      description: 'Reference book',
      coverImageUrl: 'https://m.media-amazon.com/images/I/71rpaZ-tZTL._AC_UF1000,1000_QL80_.jpg',
      category: 'Quantitative Aptitude',
      fallbackColor: Color(0xFFEF4444),
    ),
    BookModel(
      id: 'fast_track_arithmetic',
      title: 'Fast Track Objective Arithmetic',
      author: 'Rajesh Verma',
      description: 'Practice & revision',
      coverImageUrl: 'https://m.media-amazon.com/images/I/81b1PP8-cCL._AC_UF1000,1000_QL80_.jpg',
      category: 'Arithmetic',
      fallbackColor: Color(0xFFDC2626),
    ),
    BookModel(
      id: 'reasoning_rs',
      title: 'A Modern Approach to Verbal & Non-Verbal Reasoning',
      author: 'R. S. Aggarwal',
      description: 'Logical reasoning',
      coverImageUrl: 'https://m.media-amazon.com/images/I/71XvO7Z0jIL._AC_UF1000,1000_QL80_.jpg',
      category: 'Reasoning',
      fallbackColor: Color(0xFF84CC16),
    ),
    BookModel(
      id: 'objective_english',
      title: 'Objective General English',
      author: 'S. P. Bakshi',
      description: 'Grammar, vocabulary & comprehension',
      coverImageUrl: 'https://m.media-amazon.com/images/I/81xU21w6yUL._AC_UF1000,1000_QL80_.jpg',
      category: 'Verbal Ability',
      fallbackColor: Color(0xFF0284C7),
    ),
    BookModel(
      id: 'java_balagurusamy',
      title: 'Programming in Java',
      author: 'E. Balagurusamy',
      description: 'Learn Java programming from basics',
      coverImageUrl: 'https://m.media-amazon.com/images/I/71Q2uO5c4RL._AC_UF1000,1000_QL80_.jpg',
      category: 'Computer Science',
      fallbackColor: Color(0xFFEA580C),
    ),
    BookModel(
      id: 'dsa_weiss',
      title: 'Data Structures and Algorithms',
      author: 'Mark Allen Weiss',
      description: 'Core DSA concepts for placements',
      coverImageUrl: 'https://m.media-amazon.com/images/I/51w74xN9yUL._AC_UF1000,1000_QL80_.jpg',
      category: 'Data Structures',
      fallbackColor: Color(0xFF1E293B),
    ),
    BookModel(
      id: 'os_galvin',
      title: 'Operating System Concepts',
      author: 'Abraham Silberschatz',
      description: 'Understand OS fundamentals',
      coverImageUrl: 'https://m.media-amazon.com/images/I/71wE+8a1aJL._AC_UF1000,1000_QL80_.jpg',
      category: 'Operating Systems',
      fallbackColor: Color(0xFF38BDF8),
    ),
    BookModel(
      id: 'dbms_korth',
      title: 'Database System Concepts',
      author: 'Silberschatz, Korth, Sudarshan',
      description: 'Learn DBMS concepts',
      coverImageUrl: 'https://m.media-amazon.com/images/I/71fD5F2U1EL._AC_UF1000,1000_QL80_.jpg',
      category: 'Database Management',
      fallbackColor: Color(0xFF1E3A8A),
    ),
  ];
}
