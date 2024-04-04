//import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
//import 'package:flutter/widgets.dart';
import 'package:woof_works/screens/welcome_screen.dart';
import 'package:woof_works/theme/theme.dart';
// import 'package:video_player/video_player.dart';
// import 'package:chewie/chewie.dart';
//import 'package:woof_works/widgets/background_video_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      restorationScopeId: "Test",
      debugShowCheckedModeBanner: false,
      title: 'Woof Works',
      theme: lightMode,
      home: const WelcomeScreen(),
    );
  }
}
