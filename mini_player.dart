import 'package:flutter/material.dart';
import 'player_screen.dart';
import 'package:media_player_app/models/song_model.dart';
import 'package:audioplayers/audioplayers.dart';

// 🎵 Global notifier for current playing song
final ValueNotifier<SongsModel?> currentSongNotifier = ValueNotifier(null);

class MiniPlayer extends StatefulWidget {
  @override
  State<MiniPlayer> createState() => _MiniPlayerState();
}

class _MiniPlayerState extends State<MiniPlayer> {
  SongsModel instance = SongsModel(
    title: "We'll Light The Sky",
    artist: 'Lyonn',
    duration: 168,
  );
  final AudioPlayer _player = AudioPlayer();
  List<SongsModel> songs = [
    SongsModel(
        title: "Jhol-Acoustic",
        artist: 'Maanu , Annural Khalid',
        duration: 168,
        image:
            "https://res.cloudinary.com/dp0euz23s/image/upload/v1/media/song_media/jhol_xiojzo",
        audio:
            "https://res.cloudinary.com/dp0euz23s/video/authenticated/s--m4cVnekx--/v1/songs/ntkyowrkhfowip3jdgmv.mp3"),
    SongsModel(
        title: 'Fitzpleasure',
        artist: 'alt-J',
        duration: 337,
        image:
            "https://res.cloudinary.com/dp0euz23s/image/upload/v1/media/song_media/FItzPleasure_a9jh6w",
        audio:
            "https://res.cloudinary.com/dp0euz23s/video/authenticated/s--m4cVnekx--/v1/songs/ntkyowrkhfowip3jdgmv.mp3"),
    SongsModel(
        title: 'Boderline',
        artist: 'Tame Impala',
        duration: 262,
        image:
            "https://res.cloudinary.com/dp0euz23s/image/upload/v1/media/song_media/borderline_hncapf",
        audio:
            "https://res.cloudinary.com/dp0euz23s/video/authenticated/s--C6pG26n_--/v1/songs/uurta1fzzfqlg7agzb0u.mp3"),
    SongsModel(
        title: 'Kudukku',
        artist: 'Vineeth Sreenivasan , Shaan Rahman',
        duration: 197,
        image:
            "https://res.cloudinary.com/dp0euz23s/image/upload/v1/media/song_media/kudukku_pkeba9",
        audio:
            "https://res.cloudinary.com/dp0euz23s/video/authenticated/s--pMqZXyL6--/v1/songs/lxabcxmcrhzqk3mfnwvx.mp3"),
    SongsModel(
        title: 'Selfless',
        artist: 'bxkq',
        duration: 175,
        image:
            "https://res.cloudinary.com/dp0euz23s/image/upload/v1/media/song_media/selfless_dd1jpj",
        audio:
            "https://res.cloudinary.com/dp0euz23s/video/authenticated/s--WQ_bGnKG--/v1/songs/q3miepvv8pr50impupuq.mp3"),
    SongsModel(
        title: 'TE CONOCÍ - Super Slowed',
        artist: 'Lar Clobsay',
        duration: 298,
        image:
            "https://res.cloudinary.com/dp0euz23s/image/upload/v1/media/song_media/Te-Conoci_zzenvg",
        audio:
            "https://res.cloudinary.com/dp0euz23s/video/authenticated/s--E_zM_SXJ--/v1/songs/v2zqdkcsk9ijfgu9pybb.mp3"),
    SongsModel(
        title: 'Contigo Siempre',
        artist: 'Flame Runner',
        duration: 200,
        image:
            "https://res.cloudinary.com/dp0euz23s/image/upload/v1/media/song_media/contigo_p3thrr",
        audio:
            "https://res.cloudinary.com/dp0euz23s/video/authenticated/s--VDwiWBpK--/v1/songs/kjbtnbsmeejxim7birih.mp3"),
    SongsModel(
        title: "Kurumbathi Chundari Nee",
        artist: 'Vineeth Sreenivasan',
        duration: 206,
        image:
            "https://res.cloudinary.com/dp0euz23s/image/upload/v1/media/song_media/kurumbathi_szacfb",
        audio:
            "https://res.cloudinary.com/dp0euz23s/video/authenticated/s--0_Ewi6i5--/v1/songs/lequzhd7wjatuk3ywv2r.mp3"),
    SongsModel(
        title: "Amor Na Praia",
        artist: 'Flame Runner',
        duration: 200,
        image:
            "https://res.cloudinary.com/dp0euz23s/image/upload/v1/media/song_media/amor_i86dxo",
        audio:
            "https://res.cloudinary.com/dp0euz23s/video/authenticated/s--XCRA_Ka7--/v1/songs/fjkp3zjfc27hb6tu35tg.mp3"),
  ];
  bool isPlaying = false;
  String title = '';
  String artist = '';
  String image = '';
  var duration;
  String audio = '';
  setSong(index) async {
    SongsModel instance = songs[index];
    await instance.getSong();
  }

  @override
  void initState() {
    super.initState();
    setSong(0);

    setState(() {
      title = instance.title;
      artist = instance.artist;
      image != instance.image;
      duration = instance.duration;
      audio != instance.audio;
    });
    print('Audio: $audio');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown.shade50,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.brown.shade100,
        title: const Text(
          "Playlist",
          style: TextStyle(
            color: Colors.red,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      body: Column(
        children: [
          // 📋 Playlist
          Expanded(
            child: ListView.separated(
              itemCount: songs.length,
              separatorBuilder: (String, _) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final song = songs[index];
                return ListTile(
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  title: Text(
                    songs[index].title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  subtitle: Text(
                    songs[index].artist,
                    style: TextStyle(color: Colors.grey[700]),
                  ),
                  trailing: Text(
                    songs[index].duration.toString(),
                    style: const TextStyle(fontSize: 14, color: Colors.black54),
                  ),
                  onTap: () {
                    // 🎵 Update the current playing song
                    currentSongNotifier.value = song;
                    setSong(index);
                  },
                );
              },
            ),
          ),

          // 🎶 Mini Player (Reactive + Clickable)
          ValueListenableBuilder(
            valueListenable: currentSongNotifier,
            builder: (context, song, _) {
              if (song == null)
                return const SizedBox.shrink(); // hide if no song playing

              return GestureDetector(
                onTap: () {
                  // 👉 Navigate to Full Player Screen
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => PlayerScreen(
                              image: song.image!,
                              title: song.title,
                              artist: song.artist,
                              audio: song.audio!,
                            )),
                  );
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: const BoxDecoration(
                    color: Color(0xFFB71C1C), // deep red
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(12),
                      topRight: Radius.circular(12),
                    ),
                  ),
                  child: Row(
                    children: [
                      // Album Image
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          song.image ?? "https://via.placeholder.com/150",

                          fit: BoxFit.cover,
                          height: 50,
                          width: 50,
                          //image set here////////////and fit box fit later to it
                        ),
                      ),
                      const SizedBox(width: 12),

                      // Song Info
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              song.title,
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold),
                            ),
                            Text(
                              song.artist,
                              style: const TextStyle(
                                  color: Colors.white70, fontSize: 14),
                            ),
                          ],
                        ),
                      ),

                      // Play Button
                      Container(
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          padding: const EdgeInsets.all(8),
                          child: IconButton(
                            onPressed: () async {
                              try {
                                final audioUrl = (song.audio != null &&
                                        song.audio!.isNotEmpty)
                                    ? song.audio!
                                    : "https://res.cloudinary.com/dp0euz23s/video/authenticated/s--pMqZXyL6--/v1/songs/lxabcxmcrhzqk3mfnwvx.mp3";
                                _playpause(song.audio);
                                // await _player.setUrl();
                                print("Audio loaded ${audioUrl}");
                                print('Here Audio : ${song.audio}');
                                await _player.play(UrlSource(song.audio!));
                              } catch (e) {
                                print('This Audio : ${song.audio}');
                                print("Error in Audio:  $e");
                              }
                            },
                            icon: Icon(
                                isPlaying ? Icons.pause : Icons.play_arrow,
                                color: Colors.red,
                                size: 28),
                          ))
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),

      // 📌 Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,
        currentIndex: 4,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.spa), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
          BottomNavigationBarItem(
              icon: Icon(Icons.temple_buddhist_outlined), label: ""),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_bag_outlined), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.music_note), label: "Music"),
        ],
      ),
    );
  }

  void _playpause(audio) async {
    if (isPlaying) {
      await _player.pause();
    } else {
      await _player.play(UrlSource(audio));
    }
    setState(() {
      isPlaying = !isPlaying;
    });
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }
}
