import 'package:flutter/material.dart';
import 'package:news_app/models/article_response.dart' as article_model;
import 'package:news_app/models/source_response.dart' as source_model;
import 'package:news_app/network/api.dart';
import 'package:news_app/models/category_model.dart';

class HomeViewModel extends ChangeNotifier {
  int _selectedIndex = 0;
  CategoryModel? _selectedCategoryModel;
  List<source_model.Source> _sourcesList = [];
  List<article_model.Article> _articlesList = [];
  final List<CategoryModel> _categoriesList = [
    CategoryModel(
      id: "general",
      title: "General",
      imagePath: "assets/general.png",
      color: const Color(0xFF003E90),
    ),
    CategoryModel(
      id: "business",
      title: "Business",
      imagePath: "assets/busniess.png",
      color: const Color(0xFFCF7E48),
    ),
    CategoryModel(
      id: "sports",
      title: "Sports",
      imagePath: "assets/sport.png",
      color: const Color(0xFFC91C22),
    ),
    CategoryModel(
      id: "technology",
      title: "Technology",
      imagePath: "assets/technology.png",
      color: const Color(0xFF003E90),
    ),
    CategoryModel(
      id: "entertainment",
      title: "Entertainment",
      imagePath: "assets/entertainment.png",
      color: const Color(0xFF4882CF),
    ),
    CategoryModel(
      id: "health",
      title: "Health",
      imagePath: "assets/helth.png",
      color: const Color(0xFFED1E79),
    ),
    CategoryModel(
      id: "science",
      title: "Science",
      imagePath: "assets/science.png",
      color: const Color(0xFFF2D352),
    ),
  ];

  int get selectedIndex => _selectedIndex;

  CategoryModel? get selectedCategoryModel => _selectedCategoryModel;

  List<CategoryModel> get categoriesList => _categoriesList;

  List<source_model.Source> get sourcesList => _sourcesList;

  List<article_model.Article> get articlesList => _articlesList;

  void setCurrentSelectedIndex(int index) {
    _selectedIndex = index;
    getAllArticles();
    notifyListeners();
  }

  void setSelectedCategory(CategoryModel data) {
    _selectedCategoryModel = data;
    getAllSources();
    notifyListeners();
  }

  void goToHome() {
    _selectedCategoryModel = null;
    _sourcesList = [];
    _articlesList = [];
    notifyListeners();
  }

  Future<void> getAllSources() async {
    if (_selectedCategoryModel == null) return;
    try {
      _sourcesList =
      await ApiNetwork.getAllSources(_selectedCategoryModel!.id);
      if (_sourcesList.isNotEmpty) {
        _selectedIndex = 0;
        getAllArticles();
      }
      notifyListeners();
    } catch (error) {}
  }

  Future<void> getAllArticles() async {
    try {
      if (_sourcesList.isNotEmpty) {
        _articlesList = await ApiNetwork.getAllArticles(
          _sourcesList[_selectedIndex].id ?? "",
        );
        notifyListeners();
      }
    } catch (error) {}
  }
}
