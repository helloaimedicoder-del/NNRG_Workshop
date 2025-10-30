import 'package:flutter/material.dart';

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
          title: const Text('Text Widgets Examples'),
          backgroundColor: Colors.blue,
        ),
        body: const SingleChildScrollView(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Basic Text
              Text('1. Basic Text Widget'),
              SizedBox(height: 10),

              // 2. Text with Style
              Text(
                '2. Styled Text',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              SizedBox(height: 10),

              // 3. Text with Multiple Styles
              Text(
                '3. Custom Styled Text',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.purple,
                  letterSpacing: 2.0,
                  wordSpacing: 5.0,
                ),
              ),
              SizedBox(height: 10),

              // 4. Text with Decoration
              Text(
                '4. Underlined Text',
                style: TextStyle(
                  fontSize: 18,
                  decoration: TextDecoration.underline,
                  decorationColor: Colors.red,
                  decorationThickness: 2.0,
                ),
              ),
              SizedBox(height: 10),

              // 5. Text with Line Through
              Text(
                '5. Strike Through Text',
                style: TextStyle(
                  fontSize: 18,
                  decoration: TextDecoration.lineThrough,
                  decorationColor: Colors.black,
                ),
              ),
              SizedBox(height: 10),

              // 6. Italic Text
              Text(
                '6. Italic Text',
                style: TextStyle(
                  fontSize: 18,
                  fontStyle: FontStyle.italic,
                  color: Colors.green,
                ),
              ),
              SizedBox(height: 10),

              // 7. Text with Shadow
              Text(
                '7. Text with Shadow',
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.orange,
                  shadows: [
                    Shadow(
                      color: Colors.black45,
                      offset: Offset(2, 2),
                      blurRadius: 3,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),

              // 8. Text Alignment
              SizedBox(
                width: double.infinity,
                child: Text(
                  '8. Center Aligned Text',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.teal),
                ),
              ),
              SizedBox(height: 10),

              // 9. Text with Max Lines and Overflow
              Text(
                '9. Text with Overflow (Ellipsis): This is a very long text that will be truncated with ellipsis when it exceeds the maximum number of lines',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 10),

              // 10. Text with Background Color
              Text(
                '10. Text with Background',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                  backgroundColor: Colors.black,
                ),
              ),
              SizedBox(height: 10),

              // 11. RichText Widget
              RichTextExample(),
              SizedBox(height: 10),

              // 12. SelectableText
              SelectableText(
                '12. Selectable Text (Long press to select)',
                style: TextStyle(fontSize: 16, color: Colors.indigo),
              ),
              SizedBox(height: 10),

              // 13. Text with Different Font Weights
              FontWeightExample(),
              SizedBox(height: 10),

              // 14. Text with Letter Spacing
              Text(
                '14. LETTER SPACING',
                style: TextStyle(
                  fontSize: 18,
                  letterSpacing: 8.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),

              // 15. Text with Height (Line Height)
              Text(
                '15. Text with Custom Line Height\nSecond Line\nThird Line',
                style: TextStyle(
                  fontSize: 16,
                  height: 2.0,
                  color: Colors.brown,
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

// RichText Example
class RichTextExample extends StatelessWidget {
  const RichTextExample({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: const TextSpan(
        text: '11. RichText: ',
        style: TextStyle(
          fontSize: 16,
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
        children: [
          TextSpan(
            text: 'This is ',
            style: TextStyle(fontWeight: FontWeight.normal),
          ),
          TextSpan(
            text: 'colored ',
            style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
          ),
          TextSpan(
            text: 'and ',
            style: TextStyle(color: Colors.black),
          ),
          TextSpan(
            text: 'styled ',
            style: TextStyle(
              color: Colors.blue,
              fontStyle: FontStyle.italic,
            ),
          ),
          TextSpan(
            text: 'text!',
            style: TextStyle(
              color: Colors.green,
              decoration: TextDecoration.underline,
            ),
          ),
        ],
      ),
    );
  }
}

// Font Weight Example
class FontWeightExample extends StatelessWidget {
  const FontWeightExample({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '13. Font Weights:',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        Text('Thin (w100)', style: TextStyle(fontWeight: FontWeight.w100)),
        Text('Light (w300)', style: TextStyle(fontWeight: FontWeight.w300)),
        Text('Regular (w400)', style: TextStyle(fontWeight: FontWeight.w400)),
        Text('Medium (w500)', style: TextStyle(fontWeight: FontWeight.w500)),
        Text('Semi-Bold (w600)', style: TextStyle(fontWeight: FontWeight.w600)),
        Text('Bold (w700)', style: TextStyle(fontWeight: FontWeight.w700)),
        Text('Extra-Bold (w800)', style: TextStyle(fontWeight: FontWeight.w800)),
        Text('Black (w900)', style: TextStyle(fontWeight: FontWeight.w900)),
      ],
    );
  }
}