import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Responsive UI Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: ResponsiveUIDemoApp(),
    );
  }
}

class ResponsiveUIDemoApp extends StatefulWidget {
  @override
  _ResponsiveUIDemoAppState createState() => _ResponsiveUIDemoAppState();
}

class _ResponsiveUIDemoAppState extends State<ResponsiveUIDemoApp> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    // Get MediaQuery data
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    Orientation orientation = MediaQuery.of(context).orientation;
    
    // Determine device type
    String deviceType;
    if (screenWidth < 600) {
      deviceType = 'Mobile';
    } else if (screenWidth < 1024) {
      deviceType = 'Tablet';
    } else {
      deviceType = 'Desktop';
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Responsive UI - All Concepts'),
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // PART A.1 & A.2: MediaQuery & Responsive Design Principles
            _buildSectionTitle('1. MediaQuery & Device Info'),
            Card(
              elevation: 4,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Screen Width: ${screenWidth.toStringAsFixed(2)} px',
                        style: TextStyle(fontSize: 16)),
                    Text('Screen Height: ${screenHeight.toStringAsFixed(2)} px',
                        style: TextStyle(fontSize: 16)),
                    Text('Orientation: $orientation',
                        style: TextStyle(fontSize: 16)),
                    Text('Device Type: $deviceType',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold,
                            color: Colors.blue)),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),

            // PART A.3: Screen Size Categories (Breakpoints)
            _buildSectionTitle('2. Breakpoints - Responsive Layout'),
            Card(
              elevation: 4,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: screenWidth < 600 ? 1 : 
                                    screenWidth < 1024 ? 2 : 3,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 2,
                  ),
                  itemCount: 6,
                  itemBuilder: (context, index) {
                    return Container(
                      decoration: BoxDecoration(
                        color: Colors.blueAccent,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text('Item ${index + 1}',
                            style: TextStyle(color: Colors.white, fontSize: 18)),
                      ),
                    );
                  },
                ),
              ),
            ),
            SizedBox(height: 20),

            // PART A.4: Adaptive vs Responsive
            _buildSectionTitle('3. Adaptive vs Responsive'),
            
            // Responsive Container (Continuous adjustment)
            Text('Responsive (80% width):',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
            SizedBox(height: 8),
            Container(
              width: screenWidth * 0.8,
              height: 60,
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text('${(screenWidth * 0.8).toStringAsFixed(0)} px',
                    style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
            ),
            SizedBox(height: 16),

            // Adaptive Container (Fixed at breakpoints)
            Text('Adaptive (Fixed breakpoints):',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
            SizedBox(height: 8),
            Container(
              width: screenWidth < 600 ? 280 : 
                     screenWidth < 1024 ? 500 : 700,
              height: 60,
              decoration: BoxDecoration(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(screenWidth < 600 ? '280 px (Mobile)' : 
                           screenWidth < 1024 ? '500 px (Tablet)' : '700 px (Desktop)',
                    style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
            ),
            SizedBox(height: 20),

            // PART B.3: Responsive Widgets - Flexible
            _buildSectionTitle('4. Flexible Widget'),
            Card(
              elevation: 4,
              child: Container(
                height: 150,
                padding: EdgeInsets.all(8),
                child: Column(
                  children: [
                    Container(
                      height: 40,
                      color: Colors.red,
                      child: Center(child: Text('Fixed 40px',
                          style: TextStyle(color: Colors.white))),
                    ),
                    SizedBox(height: 4),
                    Flexible(
                      flex: 1,
                      child: Container(
                        color: Colors.green,
                        child: Center(child: Text('Flex 1',
                            style: TextStyle(color: Colors.white))),
                      ),
                    ),
                    SizedBox(height: 4),
                    Flexible(
                      flex: 2,
                      child: Container(
                        color: Colors.blue,
                        child: Center(child: Text('Flex 2 (2x larger)',
                            style: TextStyle(color: Colors.white))),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),

            // PART B.3: Responsive Widgets - Expanded
            _buildSectionTitle('5. Expanded Widget'),
            Card(
              elevation: 4,
              child: Container(
                height: 80,
                padding: EdgeInsets.all(8),
                child: Row(
                  children: [
                    Container(
                      width: 80,
                      color: Colors.red,
                      child: Center(child: Text('80px',
                          style: TextStyle(color: Colors.white, fontSize: 12))),
                    ),
                    SizedBox(width: 4),
                    Expanded(
                      child: Container(
                        color: Colors.green,
                        child: Center(child: Text('Expanded (fills space)',
                            style: TextStyle(color: Colors.white))),
                      ),
                    ),
                    SizedBox(width: 4),
                    Container(
                      width: 80,
                      color: Colors.blue,
                      child: Center(child: Text('80px',
                          style: TextStyle(color: Colors.white, fontSize: 12))),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),

            // PART B.3: FractionallySizedBox
            _buildSectionTitle('6. FractionallySizedBox'),
            Card(
              elevation: 4,
              child: Container(
                height: 200,
                padding: EdgeInsets.all(8),
                child: Center(
                  child: FractionallySizedBox(
                    widthFactor: 0.7,
                    heightFactor: 0.6,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.purple,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text('70% Width x 60% Height',
                            style: TextStyle(color: Colors.white, fontSize: 16)),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),

            // PART B.4: Orientation Handling
            _buildSectionTitle('7. Orientation Handling'),
            Card(
              elevation: 4,
              child: Container(
                height: 200,
                padding: EdgeInsets.all(8),
                child: OrientationBuilder(
                  builder: (context, orientation) {
                    return GridView.count(
                      crossAxisCount: orientation == Orientation.portrait ? 2 : 4,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                      children: List.generate(8, (index) {
                        return Container(
                          decoration: BoxDecoration(
                            color: Colors.teal,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text('${index + 1}',
                                    style: TextStyle(color: Colors.white,
                                        fontSize: 20, fontWeight: FontWeight.bold)),
                                Text(
                                  orientation == Orientation.portrait
                                      ? 'Portrait'
                                      : 'Landscape',
                                  style: TextStyle(color: Colors.white70, fontSize: 10),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    );
                  },
                ),
              ),
            ),
            SizedBox(height: 20),

            // PART B.3: LayoutBuilder
            _buildSectionTitle('8. LayoutBuilder'),
            Card(
              elevation: 4,
              child: Container(
                height: 150,
                padding: EdgeInsets.all(8),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    if (constraints.maxWidth < 400) {
                      return Container(
                        color: Colors.deepOrange,
                        child: Center(
                          child: Text('Single Column\n(Width < 400)',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.white, fontSize: 16)),
                        ),
                      );
                    } else {
                      return Row(
                        children: [
                          Expanded(
                            child: Container(
                              color: Colors.deepOrange,
                              child: Center(
                                child: Text('Left Panel',
                                    style: TextStyle(color: Colors.white)),
                              ),
                            ),
                          ),
                          SizedBox(width: 8),
                          Expanded(
                            child: Container(
                              color: Colors.deepPurple,
                              child: Center(
                                child: Text('Right Panel',
                                    style: TextStyle(color: Colors.white)),
                              ),
                            ),
                          ),
                        ],
                      );
                    }
                  },
                ),
              ),
            ),
            SizedBox(height: 20),

            // Summary
            _buildSectionTitle('Summary'),
            Card(
              elevation: 4,
              color: Colors.grey[100],
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('✓ MediaQuery provides device information',
                        style: TextStyle(fontSize: 14)),
                    Text('✓ Breakpoints adapt layout to screen size',
                        style: TextStyle(fontSize: 14)),
                    Text('✓ Responsive: continuous adjustment',
                        style: TextStyle(fontSize: 14)),
                    Text('✓ Adaptive: fixed layouts at breakpoints',
                        style: TextStyle(fontSize: 14)),
                    Text('✓ Flexible/Expanded: dynamic space distribution',
                        style: TextStyle(fontSize: 14)),
                    Text('✓ Orientation handling for portrait/landscape',
                        style: TextStyle(fontSize: 14)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12, top: 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.blueAccent,
        ),
      ),
    );
  }
}