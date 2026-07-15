import 'package:flutter/material.dart';

abstract class BaseScreenViewModel extends ChangeNotifier {
  String _searchQuery = '';

  String get searchQuery => _searchQuery;

  set searchQuery(String value) {
    if (_searchQuery == value) return;
    _searchQuery = value;
    notifyListeners();
  }

  void updateSearch(String value) {
    searchQuery = value;
  }
}
