import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Transform Animations Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const AnimationDemoPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class AnimationDemoPage extends StatefulWidget {
  const AnimationDemoPage({Key? key}) : super(key: key);

  @override
  State<AnimationDemoPage> createState() => _AnimationDemoPageState();
}

class _AnimationDemoPageState extends State<AnimationDemoPage>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late AnimationController _scaleController;
  late AnimationController _rotateController;
  late AnimationController _combinedController;

  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rotateAnimation;
  late Animation<double> _combinedFadeAnimation;
  late Animation<Offset> _combinedSlideAnimation;

  @override
  void initState() {
    super.initState();

    // Fade Animation Controller
    _fadeController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );

    // Slide Animation Controller
    _slideController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(-1.0, 0.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeInOut,
    ));

    // Scale Animation Controller
    _scaleController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.elasticOut),
    );

    // Rotate Animation Controller
    _rotateController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _rotateAnimation = Tween<double>(begin: 0.0, end: 2.0).animate(
      CurvedAnimation(parent: _rotateController, curve: Curves.easeInOut),
    );

    // Combined Animation Controller
    _combinedController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _combinedFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _combinedController, curve: Curves.easeIn),
    );
    _combinedSlideAnimation = Tween<Offset>(
      begin: const Offset(0.0, 1.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _combinedController,
      curve: Curves.easeOut,
    ));
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _scaleController.dispose();
    _rotateController.dispose();
    _combinedController.dispose();
    super.dispose();
  }

  void _playAnimation(AnimationController controller) {
    if (controller.status == AnimationStatus.completed) {
      controller.reverse();
    } else {
      controller.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Transform Animations Demo'),
        elevation: 2,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Fade Animation
            _buildAnimationCard(
              title: '1. Fade Animation',
              description: 'FadeTransition - Opacity animation',
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: _buildAnimatedBox(Colors.blue, 'Fade'),
              ),
              onPressed: () => _playAnimation(_fadeController),
            ),
            const SizedBox(height: 20),

            // Slide Animation
            _buildAnimationCard(
              title: '2. Slide Animation',
              description: 'SlideTransition - Position animation',
              child: SlideTransition(
                position: _slideAnimation,
                child: _buildAnimatedBox(Colors.green, 'Slide'),
              ),
              onPressed: () => _playAnimation(_slideController),
            ),
            const SizedBox(height: 20),

            // Scale Animation
            _buildAnimationCard(
              title: '3. Scale Animation',
              description: 'ScaleTransition - Size animation',
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: _buildAnimatedBox(Colors.orange, 'Scale'),
              ),
              onPressed: () => _playAnimation(_scaleController),
            ),
            const SizedBox(height: 20),

            // Rotate Animation
            _buildAnimationCard(
              title: '4. Rotation Animation',
              description: 'RotationTransition - Rotate animation',
              child: RotationTransition(
                turns: _rotateAnimation,
                child: _buildAnimatedBox(Colors.purple, 'Rotate'),
              ),
              onPressed: () => _playAnimation(_rotateController),
            ),
            const SizedBox(height: 20),

            // Combined Animation
            _buildAnimationCard(
              title: '5. Combined Animation',
              description: 'Fade + Slide combined',
              child: FadeTransition(
                opacity: _combinedFadeAnimation,
                child: SlideTransition(
                  position: _combinedSlideAnimation,
                  child: _buildAnimatedBox(Colors.red, 'Combined'),
                ),
              ),
              onPressed: () => _playAnimation(_combinedController),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildAnimationCard({
    required String title,
    required String description,
    required Widget child,
    required VoidCallback onPressed,
  }) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              description,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 20),
            Container(
              height: 150,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: child,
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onPressed,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                child: const Text('Play Animation'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnimatedBox(Color color, String label) {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.4),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Center(
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}