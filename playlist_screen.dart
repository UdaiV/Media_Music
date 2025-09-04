import 'package:flutter/material.dart';
import 'package:media_player_app/models/song_model.dart';

class PlaylistScreen extends StatelessWidget {
  List songs = [
    SongsModel(title: "We'll Light The Sky", artist: 'Lyonn', duration: 168),
    SongsModel(title: 'Set Me Free', artist: 'Chasing Eidolon', duration: 337),
    SongsModel(
        title: 'Everything is good', artist: 'Addict Sound', duration: 262),
    SongsModel(title: 'Day Free', artist: 'JeKk', duration: 197),
    SongsModel(
        title: 'Positive Emotions', artist: 'StereoResonance', duration: 175),
    SongsModel(
        title: 'i never do what you want',
        artist: 'Lar Clobsay',
        duration: 298),
    SongsModel(title: 'For a Song', artist: '"Big Infinite', duration: 200),
    SongsModel(
        title: "Don't Lose Your Way", artist: 'Olga Zhilkova', duration: 206),
    SongsModel(title: "Vacational Time", artist: 'Silver-Stage', duration: 200),
  ];

  PlaylistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown.shade50, // subtle bg like screenshot
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.brown.shade50,
        title: const Text(
          "Playlist",
          style: TextStyle(
              color: Colors.red, fontWeight: FontWeight.bold, fontSize: 19),
        ),
        centerTitle: true,
        leading: Icon(
          Icons.queue_music_rounded,
          color: Colors.red,
          size: 30,
        ),
      ),

      body: ListView.separated(
        itemCount: songs.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final song = songs[index];
          return ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            title: Text(
              song["title"]!,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            subtitle: Text(
              song["artist"]!,
              style: TextStyle(color: Colors.grey[700]),
            ),
            trailing: Text(
              song["duration"]!,
              style: const TextStyle(fontSize: 14, color: Colors.black54),
            ),
            onTap: () {
              Navigator.pushNamed(context, '/player');
            },
          );
        },
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.spa), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
          BottomNavigationBarItem(
              icon: Icon(Icons.temple_buddhist_outlined), label: ''),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_bag_outlined), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.music_note), label: "Music"),
        ],
        currentIndex: 4,
      ),
    );
  }
}
