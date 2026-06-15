import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/photo_provider.dart';
import 'screens/photo_list_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => PhotoProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Photo Gallery',
      home: const PhotoListScreen(),
    );
  }
}