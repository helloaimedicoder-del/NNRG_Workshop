import 'package:flutter/material.dart';
import 'dart:typed_data';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Image Widgets Examples'),
          backgroundColor: Colors.blue,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Network Image
              const Text(
                '1. Network Image',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Image.network(
                'https://picsum.photos/300/200',
                width: 300,
                height: 200,
              ),
              const SizedBox(height: 20),

              // 2. Network Image with Loading Indicator
              const Text(
                '2. Network Image with Loading',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const NetworkImageWithLoading(),
              const SizedBox(height: 20),

              // 3. Image with BoxFit.cover
              const Text(
                '3. Image with BoxFit.cover',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Image.network(
                'https://picsum.photos/400/300',
                width: 300,
                height: 150,
                fit: BoxFit.cover,
              ),
              const SizedBox(height: 20),

              // 4. Image with BoxFit.contain
              const Text(
                '4. Image with BoxFit.contain',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Container(
                color: Colors.grey[300],
                width: 300,
                height: 150,
                child: Image.network(
                  'https://picsum.photos/400/300',
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 20),

              // 5. Image with BoxFit.fill
              const Text(
                '5. Image with BoxFit.fill',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Image.network(
                'https://picsum.photos/250/250',
                width: 300,
                height: 150,
                fit: BoxFit.fill,
              ),
              const SizedBox(height: 20),

              // 6. Circular Image with ClipOval
              const Text(
                '6. Circular Image (ClipOval)',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              ClipOval(
                child: Image.network(
                  'https://picsum.photos/200/200',
                  width: 150,
                  height: 150,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 20),

              // 7. Rounded Corner Image with ClipRRect
              const Text(
                '7. Rounded Corner Image (ClipRRect)',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  'https://picsum.photos/300/200',
                  width: 300,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 20),

              // 8. CircleAvatar with Image
              const Text(
                '8. CircleAvatar with Network Image',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const CircleAvatar(
                radius: 75,
                backgroundImage: NetworkImage('https://picsum.photos/150/150'),
              ),
              const SizedBox(height: 20),

              // 9. Image with Color Filter
              const Text(
                '9. Image with Color Filter',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              ColorFiltered(
                colorFilter: ColorFilter.mode(
                  Colors.blue.withOpacity(0.5),
                  BlendMode.color,
                ),
                child: Image.network(
                  'https://picsum.photos/300/200',
                  width: 300,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 20),

              // 10. Image with Opacity
              const Text(
                '10. Image with Opacity',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Opacity(
                opacity: 0.5,
                child: Image.network(
                  'https://picsum.photos/300/200',
                  width: 300,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 20),

              // 11. FadeInImage with Placeholder
              const Text(
                '11. FadeInImage with Placeholder',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              FadeInImage.memoryNetwork(
                placeholder: kTransparentImage,
                image: 'https://picsum.photos/300/200',
                width: 300,
                height: 200,
                fit: BoxFit.cover,
              ),
              const SizedBox(height: 20),

              // 12. Image with Border using Container
              const Text(
                '12. Image with Border (Container)',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.blue, width: 5),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    'https://picsum.photos/300/200',
                    width: 300,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // 13. Image with Shadow using Container
              const Text(
                '13. Image with Shadow',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      spreadRadius: 5,
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.network(
                    'https://picsum.photos/300/200',
                    width: 300,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // 14. Icon Widget
              const Text(
                '14. Icon Widget',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Row(
                children: [
                  Icon(Icons.favorite, size: 50, color: Colors.red),
                  SizedBox(width: 20),
                  Icon(Icons.star, size: 50, color: Colors.amber),
                  SizedBox(width: 20),
                  Icon(Icons.thumb_up, size: 50, color: Colors.blue),
                  SizedBox(width: 20),
                  Icon(Icons.home, size: 50, color: Colors.green),
                ],
              ),
              const SizedBox(height: 20),

              // 15. AspectRatio with Image
              const Text(
                '15. AspectRatio Image (16:9)',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              AspectRatio(
                aspectRatio: 16 / 9,
                child: Image.network(
                  'https://picsum.photos/400/300',
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 20),

              // 16. Image with Gradient Overlay
              const Text(
                '16. Image with Gradient Overlay',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const ImageWithGradient(),
              const SizedBox(height: 20),

              // 17. Asset Image Example (commented as it needs assets)
              const Text(
                '17. Asset Image (Add to pubspec.yaml)',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Text(
                'Image.asset(\'assets/images/my_image.png\')',
                style: TextStyle(
                  fontFamily: 'monospace',
                  backgroundColor: Colors.grey[200],
                ),
              ),
              const SizedBox(height: 20),

              // 18. Grayscale Image
              const Text(
                '18. Grayscale Image',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              ColorFiltered(
                colorFilter: const ColorFilter.mode(
                  Colors.grey,
                  BlendMode.saturation,
                ),
                child: Image.network(
                  'https://picsum.photos/300/200',
                  width: 300,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 20),

              // 19. Image with Frame/Card
              const Text(
                '19. Image in Card Widget',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.network(
                    'https://picsum.photos/300/200',
                    width: 300,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

// Transparent image placeholder as Uint8List
final Uint8List kTransparentImage = Uint8List.fromList([
  0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, 0x00, 0x00, 0x00, 0x0D,
  0x49, 0x48, 0x44, 0x52, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01,
  0x08, 0x06, 0x00, 0x00, 0x00, 0x1F, 0x15, 0xC4, 0x89, 0x00, 0x00, 0x00,
  0x0A, 0x49, 0x44, 0x41, 0x54, 0x78, 0x9C, 0x63, 0x00, 0x01, 0x00, 0x00,
  0x05, 0x00, 0x01, 0x0D, 0x0A, 0x2D, 0xB4, 0x00, 0x00, 0x00, 0x00, 0x49,
  0x45, 0x4E, 0x44, 0xAE, 0x42, 0x60, 0x82,
]);

// Network Image with Loading Indicator
class NetworkImageWithLoading extends StatelessWidget {
  const NetworkImageWithLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.network(
      'https://picsum.photos/300/200',
      width: 300,
      height: 200,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) {
          return child;
        }
        return SizedBox(
          width: 300,
          height: 200,
          child: Center(
            child: CircularProgressIndicator(
              value: loadingProgress.expectedTotalBytes != null
                  ? loadingProgress.cumulativeBytesLoaded /
                      loadingProgress.expectedTotalBytes!
                  : null,
            ),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: 300,
          height: 200,
          color: Colors.grey[300],
          child: const Center(
            child: Icon(Icons.error, size: 50, color: Colors.red),
          ),
        );
      },
    );
  }
}

// Image with Gradient Overlay
class ImageWithGradient extends StatelessWidget {
  const ImageWithGradient({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.network(
          'https://picsum.photos/300/200',
          width: 300,
          height: 200,
          fit: BoxFit.cover,
        ),
        Container(
          width: 300,
          height: 200,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.transparent,
                Colors.black.withOpacity(0.7),
              ],
            ),
          ),
        ),
        const Positioned(
          bottom: 10,
          left: 10,
          child: Text(
            'Gradient Overlay',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}