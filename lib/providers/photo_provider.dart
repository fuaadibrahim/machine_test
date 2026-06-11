import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import '../models/photo_model.dart';

final photoProvider = FutureProvider<List<PhotoModel>>((ref) async {
  final response = await http.get(
    Uri.parse('https://picsum.photos/v2/list?limit=30'),
  );
  if (response.statusCode == 200) {
    final List data = jsonDecode(response.body);
    return data.map((e) => PhotoModel.fromJson(e)).toList();
  }
  throw Exception('Failed to load photos');
});