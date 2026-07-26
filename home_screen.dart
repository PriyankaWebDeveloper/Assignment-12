import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  void initState() {
    super.initState();
    _checkFirstTime();
  }

  Future<void> _checkFirstTime() async {
    final prefs = await SharedPreferences.getInstance();
    final bool isFirstTime = prefs.getBool("isFirstTime") ?? true;

    if (isFirstTime) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _showWelcomeDialog();
      });
      prefs.setBool("isFirstTime", false);
    }
  }

  void _showWelcomeDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Welcome"),
          content: const Text("This is a MediaQuery demonstration."),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text("Got it"),
            ),
          ],
        );
      },
    );
  }

  List<Widget> buildBoxes() {
    return [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 10),
        child: Container(
          width: double.infinity,
          height: 100,
          color: Colors.orange,
        ),
      ),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Container(
          width: double.infinity,
          height: 100,
          color: Colors.green,
        ),
      ),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Container(
          width: double.infinity,
          height: 100,
          color: Colors.blue,
        ),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final orientation = MediaQuery.of(context).orientation;
    final padding = MediaQuery.of(context).padding;

    final platform = Platform.isAndroid
        ? "Android"
        : Platform.isIOS
        ? "iOS"
        : "Other";

    return Scaffold(
      appBar: AppBar(title: const Text("Favorite Places")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 10),

            Text(
              "Platform: $platform",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            Text("Width: ${size.width.toStringAsFixed(0)}"),
            Text("Height: ${size.height.toStringAsFixed(0)}"),
            Text("Orientation: $orientation"),
            Text("Top Padding: ${padding.top.toStringAsFixed(0)}"),

            orientation == Orientation.portrait
                ? Column(children: buildBoxes())
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: buildBoxes()[0]),
                      Expanded(child: buildBoxes()[1]),
                      Expanded(child: buildBoxes()[2]),
                    ],
                  ),
          ],
        ),
      ),
    );
  }
}
