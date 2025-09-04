import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class SongsModel {
  String title;
  String artist;
  final int duration;
  final String? image;
  final String? audio;

  SongsModel(
      {required this.title,
      required this.artist,
      required this.duration,
      this.image,
      this.audio});

  factory SongsModel.fromJson(Map<String, dynamic> json) {
    return SongsModel(
        title: json['title'] ?? 'Title',
        artist: json['artist'] ?? 'Artist',
        duration: json['duration'] ?? 0,
        image: (json['home_media'] != null &&
                json['home_media'].toString().isNotEmpty)
            ? json['home_media']
            : "https://via.placeholder.com/150",
        audio: json['stream_url']);
        
  }

  Future<void> getSong() async {
    String api = 'http://templerun.click/api/song/songs/';
    try {
      final response = await http.get(Uri.parse(api));
      final data = jsonDecode(response.body);

      final songs = data['songs'];
      for (var song in songs) {
        // print("Title: ${song['title']}");
        // print("Artist: ${song['artist']}");
        // print("Audio: ${song['stream_url']}");
        // print("Media: ${song['media']}");
        SongsModel(
            title: song['title'], artist: song['artist'], duration: duration);
      }
    } catch (e) {
      print('No data Found: $e');
    }
  }
}
