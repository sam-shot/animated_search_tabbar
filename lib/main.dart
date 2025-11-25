import 'package:animated_search_tabbar/animated_tab_search.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  bool _renderSlow = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Column(
          children: [
            Text(
              'Animated Search \nTabBar',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 50),
            AnimatedTabSearch(
              key: ValueKey(_renderSlow),
              duration: Duration(milliseconds: _renderSlow ? 2000 : 270),
            ),
          ],
        ),
        backgroundColor: Colors.white.withAlpha(245),
        bottomSheet: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Switch(
                value: _renderSlow,
                onChanged: (value) {
                  setState(() {
                    _renderSlow = value;
                  });
                },
              ),
              Text('Render Slowly'),
            ],
          ),
        ),
      ),
    );
  }
}
