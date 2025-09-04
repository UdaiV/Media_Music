import 'package:flutter/material.dart';
import 'package:media_player_app/screens/mini_player.dart';
import 'package:media_player_app/screens/player_screen.dart';
import 'package:media_player_app/screens/playlist_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: 'miniplayer',
      routes: {
        '/playlist': (context) => PlaylistScreen(),
        '/player': (context) => PlayerScreen(image: '',title: '',artist: '',audio: '',),
        'miniplayer': (context) => MiniPlayer()
      },
      debugShowCheckedModeBanner: false,
    );
  }
}
