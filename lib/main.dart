import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_pick/home_screen.dart';
import 'package:image_pick/media_provider.dart';
import 'package:image_pick/pick_image.dart';
import 'package:image_pick/pick_multiple_image.dart';
import 'package:image_pick/video_pick.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (context) => MediaProvider())],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomeScreen());
  }
}
