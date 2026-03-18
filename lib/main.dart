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
      home:  GalleryPage(),
    );
  }
}

class GalleryPage extends StatelessWidget {
   GalleryPage({super.key});
final List<String> imageUrls = [
  "https://picsum.photos/id/101/500/500",
  "https://picsum.photos/id/102/500/500",
  "https://picsum.photos/id/103/500/500",
  "https://picsum.photos/id/104/500/500",
  "https://picsum.photos/id/111/500/500",
  "https://picsum.photos/id/106/500/500"
  "https://picsum.photos/id/107/500/500",
  "https://picsum.photos/id/108/500/500",
  "https://picsum.photos/id/109/500/500",
  "https://picsum.photos/id/110/500/500",
];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Grid Gallery'),
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: imageUrls.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,            
          mainAxisSpacing: 10,          
          crossAxisSpacing: 10,         
        ),
itemBuilder: (context, index) {
  return GestureDetector(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ImagePreviewPage(
            imageUrl: imageUrls[index],
          ),
        ),
      );
    },
    child: AspectRatio(
      aspectRatio: 1,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.network(
          imageUrls[index],
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: Colors.grey.shade300,
              child: const Icon(Icons.error),
            );
          },
        ),
      ),
    ),
  );
},
      ),
      
    );
    
  }
  
}
class ImagePreviewPage extends StatelessWidget {
  final String imageUrl;

  const ImagePreviewPage({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
  backgroundColor: Colors.white,
  leading: IconButton(
    icon: const Icon(Icons.arrow_back),
    onPressed: () {
      Navigator.pop(context);
    },
  ),
),
      body: Center(
        child: Image.network(
          imageUrl,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
} 