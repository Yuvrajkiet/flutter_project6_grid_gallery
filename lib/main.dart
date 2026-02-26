import 'package:flutter/material.dart';

void main() {
  runApp(const GridGalleryApp());
}

class GridGalleryApp extends StatelessWidget {
  const GridGalleryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const GalleryPage(),
    );
  }
}

class GalleryPage extends StatelessWidget {
  const GalleryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Grid Gallery'),
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: 20, 
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,            
          mainAxisSpacing: 10,          
          crossAxisSpacing: 10,         
        ),
        itemBuilder: (context, index) {
          return Container(
            color: Colors.grey.shade300,
          );
        },
      ),
    );
  }
} 