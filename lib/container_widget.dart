import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Container Widgets Demo'),
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Section Title
              const Text(
                '1. Basic Container',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Container(
                width: 200,
                height: 100,
                color: Colors.blue,
                child: const Center(
                  child: Text(
                    'Basic Container',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // Container with Custom Size
              const Text(
                '2. Container with Custom Size',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    color: Colors.red,
                  ),
                  const SizedBox(width: 10),
                  Container(
                    width: 150,
                    height: 80,
                    color: Colors.green,
                  ),
                  const SizedBox(width: 10),
                  Container(
                    width: 80,
                    height: 120,
                    color: Colors.orange,
                  ),
                ],
              ),
              const SizedBox(height: 30),

              // Container with Padding
              const Text(
                '3. Container with Padding',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Container(
                color: Colors.purple,
                padding: const EdgeInsets.all(20),
                child: const Text(
                  'Container with 20px padding on all sides',
                  style: TextStyle(color: Colors.white),
                ),
              ),
              const SizedBox(height: 10),
              Container(
                color: Colors.indigo,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                child: const Text(
                  'Horizontal: 30px, Vertical: 15px',
                  style: TextStyle(color: Colors.white),
                ),
              ),
              const SizedBox(height: 30),

              // Container with Margin
              const Text(
                '4. Container with Margin',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Container(
                color: Colors.grey[300],
                child: Container(
                  margin: const EdgeInsets.all(20),
                  color: Colors.cyan,
                  padding: const EdgeInsets.all(15),
                  child: const Text(
                    'Container with 20px margin',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // Container with Border Radius
              const Text(
                '5. Container with Border Radius',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: Colors.pink,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Center(
                      child: Text('Radius 10'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: Colors.amber,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: const Center(
                      child: Text('Radius 25'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: Colors.lime,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: const Center(
                      child: Text('Radius 50'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),

              // Container with Border
              const Text(
                '6. Container with Border',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: Colors.blue,
                    width: 3,
                  ),
                ),
                child: const Text('Container with solid border'),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: Colors.red,
                    width: 5,
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Text('Container with border and rounded corners'),
              ),
              const SizedBox(height: 30),

              // Container with Custom Border
              const Text(
                '7. Container with Custom Borders',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(15),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  border: Border(
                    left: BorderSide(color: Colors.red, width: 5),
                    top: BorderSide(color: Colors.blue, width: 5),
                    right: BorderSide(color: Colors.green, width: 5),
                    bottom: BorderSide(color: Colors.orange, width: 5),
                  ),
                ),
                child: const Text('Container with different colored borders'),
              ),
              const SizedBox(height: 30),

              // Container with Shadow
              const Text(
                '8. Container with Shadow',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      spreadRadius: 5,
                      blurRadius: 7,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: const Text('Container with shadow'),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.blue,
                      spreadRadius: 3,
                      blurRadius: 10,
                      offset: Offset(5, 5),
                    ),
                  ],
                ),
                child: const Text('Container with colored shadow'),
              ),
              const SizedBox(height: 30),

              // Container with Gradient
              const Text(
                '9. Container with Gradient',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                height: 100,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.blue, Colors.purple],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
                child: const Center(
                  child: Text(
                    'Linear Gradient',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                height: 100,
                decoration: const BoxDecoration(
                  gradient: RadialGradient(
                    colors: [Colors.yellow, Colors.orange, Colors.red],
                    center: Alignment.center,
                    radius: 1.0,
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
                child: const Center(
                  child: Text(
                    'Radial Gradient',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                height: 100,
                decoration: const BoxDecoration(
                  gradient: SweepGradient(
                    colors: [
                      Colors.red,
                      Colors.orange,
                      Colors.yellow,
                      Colors.green,
                      Colors.blue,
                      Colors.indigo,
                      Colors.purple,
                      Colors.red,
                    ],
                    center: Alignment.center,
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
                child: const Center(
                  child: Text(
                    'Sweep Gradient',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // Container with Alignment
              const Text(
                '10. Container with Alignment',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                height: 150,
                color: Colors.grey[300],
                child: Container(
                  width: 100,
                  height: 50,
                  color: Colors.blue,
                  alignment: Alignment.topLeft,
                  child: const Text(
                    'Top Left',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                height: 150,
                color: Colors.grey[300],
                child: Container(
                  width: 100,
                  height: 50,
                  color: Colors.green,
                  alignment: Alignment.center,
                  child: const Text(
                    'Center',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                height: 150,
                color: Colors.grey[300],
                child: Container(
                  width: 100,
                  height: 50,
                  color: Colors.red,
                  alignment: Alignment.bottomRight,
                  child: const Text(
                    'Bottom Right',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // Container with Transform
              const Text(
                '11. Container with Transform',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Transform.rotate(
                    angle: 0.2,
                    child: Container(
                      width: 80,
                      height: 80,
                      color: Colors.purple,
                      child: const Center(child: Text('Rotated')),
                    ),
                  ),
                  Transform.scale(
                    scale: 1.2,
                    child: Container(
                      width: 80,
                      height: 80,
                      color: Colors.teal,
                      child: const Center(child: Text('Scaled')),
                    ),
                  ),
                  Transform.translate(
                    offset: const Offset(0, -10),
                    child: Container(
                      width: 80,
                      height: 80,
                      color: Colors.orange,
                      child: const Center(child: Text('Translated')),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),

              // Nested Containers
              const Text(
                '12. Nested Containers',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.orange,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.yellow,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: const Text(
                      'Nested Containers',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // Container with Image Background
              const Text(
                '13. Container with Constraints',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Container(
                constraints: const BoxConstraints(
                  minWidth: 100,
                  maxWidth: 300,
                  minHeight: 50,
                  maxHeight: 100,
                ),
                color: Colors.blueGrey,
                child: const Center(
                  child: Text(
                    'Container with min/max constraints',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // Container with ClipPath
              const Text(
                '14. Container with Clipping',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Container(
                      width: 80,
                      height: 80,
                      color: Colors.pink,
                      child: const Center(child: Text('Rounded')),
                    ),
                  ),
                  ClipOval(
                    child: Container(
                      width: 80,
                      height: 80,
                      color: Colors.cyan,
                      child: const Center(child: Text('Oval')),
                    ),
                  ),
                  ClipRect(
                    child: Container(
                      width: 80,
                      height: 80,
                      color: Colors.lime,
                      child: const Center(child: Text('Rect')),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),

              // Full Width Container
              const Text(
                '15. Full Width Container',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                height: 100,
                color: Colors.deepPurple,
                child: const Center(
                  child: Text(
                    'Full Width Container',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}