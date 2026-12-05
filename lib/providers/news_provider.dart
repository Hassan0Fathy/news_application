import 'package:flutter/material.dart';
import 'package:news_application/models/news_model.dart';
import 'package:news_application/services/news_service.dart';

class NewsProvider extends ChangeNotifier {
  NewsModel? model;
  Future<void> getAll(String category) async {
    model = await NewsService.fetchData(category);
    notifyListeners();
  }
}
