import 'package:flutter/material.dart';

class CategoryModel {
  final int id;
  final String name;
  final IconData? icon; // أضفنا متغير الأيقونة هنا

  CategoryModel({
    required this.id,
    required this.name,
    this.icon,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      // تحويل الاسم القادم من الـ API إلى IconData إذا وجد
      icon: _getIconDataFromString(json['icon_name'] ?? json['icon']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon': icon?.codePoint, // أو إرسال الاسم حسب ما يتطلبه الـ Backend
    };
  }

  /// دالة مساعدة لتحويل اسم الأيقونة (String) إلى IconData
  static IconData _getIconDataFromString(String? iconName) {
    switch (iconName) {
      case 'laptop':
        return Icons.laptop_chromebook;
      case 'chair':
        return Icons.chair_outlined;
      case 'clothes':
        return Icons.checkroom_outlined;
      case 'book':
        return Icons.menu_book_outlined;
      case 'sports':
        return Icons.sports_basketball_outlined;
      default:
        return Icons.category_outlined; // أيقونة افتراضية في حال عدم وجود أيقونة
    }
  }
}