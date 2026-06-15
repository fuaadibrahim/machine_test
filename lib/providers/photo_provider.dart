import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../models/photo_model.dart';

class PhotoProvider extends ChangeNotifier {
  List<PhotoModel> _photos = [];
  bool _isLoading = false;
  String? _error;

  List<PhotoModel> get photos => _photos;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchPhotos() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await http.get(
        Uri.parse('https://picsum.photos/v2/list?limit=30'),
      );

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);

        _photos = data
            .map((e) => PhotoModel.fromJson(e))
            .toList();
      } else {
        _error = 'Failed to load photos';
      }
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }
}