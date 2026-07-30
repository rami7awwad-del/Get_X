import 'package:flutter/material.dart';
import '../models/category.dart';

class RemoteService {
  final List<CategoryModel> _categories = [
    CategoryModel(id: 1, name: "Electronics", icon: Icons.laptop_chromebook),
    CategoryModel(id: 2, name: "Furniture", icon: Icons.chair_outlined),
    CategoryModel(id: 3, name: "Clothing", icon: Icons.checkroom_outlined),
    CategoryModel(id: 4, name: "Books", icon: Icons.menu_book_outlined),
    CategoryModel(id: 5, name: "Beauty", icon: Icons.face_outlined),
    CategoryModel(id: 6, name: "Sports", icon: Icons.sports_basketball_outlined),
    CategoryModel(id: 7, name: "Electronics", icon: Icons.laptop_chromebook),
    CategoryModel(id: 8, name: "Furniture", icon: Icons.chair_outlined),
    CategoryModel(id: 9, name: "Clothing", icon: Icons.checkroom_outlined),
    CategoryModel(id: 10, name: "Books", icon: Icons.menu_book_outlined),
    CategoryModel(id: 11, name: "Beauty", icon: Icons.face_outlined),
    CategoryModel(id: 12, name: "Sports", icon: Icons.sports_basketball_outlined),
  ];

  Future<List<CategoryModel>> get(String endpoint) async {
    debugPrint("GET: $endpoint");

    await Future.delayed(const Duration(seconds: 2));

    debugPrint("GET response: $_categories");

    return List.from(_categories);
  }

  Future<CategoryModel> post(String endpoint, CategoryModel category) async {
    debugPrint("POST: $endpoint");
    debugPrint("Data: ${category.toJson()}");

    await Future.delayed(const Duration(seconds: 2));

    final newCategory = CategoryModel(
      id: _categories.length + 1,
      name: category.name,
      icon: category.icon ?? Icons.category_outlined,
    );

    _categories.add(newCategory);

    debugPrint("POST response: ${newCategory.toJson()}");

    return newCategory;
  }

  Future<CategoryModel> put(String endpoint, CategoryModel category) async {
    debugPrint("PUT: $endpoint");
    debugPrint("Data: ${category.toJson()}");

    await Future.delayed(const Duration(seconds: 2));

    final index = _categories.indexWhere((c) => c.id == category.id);

    if (index == -1) {
      throw Exception("Category not found");
    }

    _categories[index] = category;

    debugPrint("PUT response: ${_categories[index].toJson()}");

    return _categories[index];
  }

  Future<bool> delete(String endpoint, int id) async {
    debugPrint("DELETE: $endpoint");

    await Future.delayed(const Duration(seconds: 2));

    _categories.removeWhere((c) => c.id == id);

    debugPrint("DELETE response: Category deleted");

    return true;
  }
}