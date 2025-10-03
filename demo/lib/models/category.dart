// import 'package:flutter/material.dart';

// /// A data model class that represents a category on the home screen.
// class Category {
//   final String id;
//   final String name;
//   final String icon; // Using a String for emoji icons
//   final Color color;

//   const Category({
//     required this.id,
//     required this.name,
//     required this.icon,
//     required this.color,
//   });
// }


import 'package:flutter/material.dart';

class Category {
  final String id;
  final String name;
  final String imageUrl; // Added for the new design
  final IconData icon;   // Kept for the icon next to the title

  Category({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.icon,
  });
}

