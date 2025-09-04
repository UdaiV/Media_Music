import 'package:flutter/material.dart';
import 'package:media_player_app/models/song_model.dart';
import 'package:audioplayers/audioplayers.dart';

class PlayerScreen extends StatefulWidget {
  String image = '';
  String title = '';
  String artist = '';
  String audio = '';

  PlayerScreen(
      {super.key,
      required this.image,
      required this.title,
      required this.artist,
      required this.audio});

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  final AudioPlayer _player = AudioPlayer();
  bool isPlaying = false;
  List<SongsModel> songs = [
    SongsModel(
        title: "Jhol-Acoustic",
        artist: 'Maanu , Annural Khalid',
        duration: 168,
        image:
            "https://res.cloudinary.com/dp0euz23s/image/upload/v1/media/song_media/jhol_xiojzo",
        audio: ""),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: () {
              Navigator.pushNamed(context, 'miniplayer');
            },
            icon: Icon(Icons.arrow_back)),
      ),
      body: Stack(
        children: [
          // 🎨 Background Image
          Image.network(
            widget.image,
            fit: BoxFit.cover,
          ),
          // 🔥 Gradient Overlay (for readability)
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(0.8),
                  Colors.black.withOpacity(0.8),
                ],
              ),
            ),
          ),

          // 🎵 Song Info + Controls
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              const SizedBox(height: 20),

              // Song Title
              Text(
                widget.title,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                widget.artist,
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),

              const SizedBox(height: 30),

              // Progress bar with time
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    Slider(
                      value: 80,
                      min: 0,
                      max: 360, // song duration in seconds
                      activeColor: Colors.white,
                      inactiveColor: Colors.white38,
                      onChanged: (value) {},
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("01:35", style: TextStyle(color: Colors.white70)),
                        Text('06:00', style: TextStyle(color: Colors.white70)),
                      ],
                    )
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // 🎧 Music Controls
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Icon(Icons.volume_down, color: Colors.white, size: 28),
                  Icon(Icons.skip_previous, color: Colors.white, size: 36),

                  // Play button (highlighted)
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.red,
                    ),
                    child: Icon(isPlaying ? Icons.play_arrow : Icons.pause,
                        color: Colors.white, size: 36),
                  ),

                  Icon(Icons.skip_next, color: Colors.white, size: 36),
                  Icon(Icons.queue_music_outlined,
                      color: Colors.white, size: 28),
                ],
              ),

              const SizedBox(height: 60),
            ],
          ),
        ],
      ),

      // 📌 Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,
        currentIndex: 4, // "Music" tab selected
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.spa), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
          BottomNavigationBarItem(
              icon: Icon(Icons.temple_buddhist_outlined), label: ""),
          BottomNavigationBarItem(
              icon: Icon(
                Icons.shopping_bag_outlined,
              ),
              label: ''),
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
