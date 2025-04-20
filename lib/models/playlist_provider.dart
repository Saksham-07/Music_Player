import 'package:flutter/cupertino.dart';
import 'package:music/models/song.dart';
import 'package:audioplayers/audioplayers.dart';

class PlaylistProvider extends ChangeNotifier{
  final List<Song> _playlist = [

    Song(
      songName: "Meri mehboob",
      artistName: "Honey Singh",
      songImage: "assets/image/image-1.jpg",
      audioPath: "audio/song-1.mp3",
    ),
    Song(
      songName: "Call Aundi",
      artistName: "Honey Singh",
      songImage: "assets/image/image-2.jpg",
      audioPath: "audio/song-2.mp3",
    ),
    Song(
      songName: "Aankhon Aankhon",
      artistName: "Honey Singh",
      songImage: "assets/image/ankho_ankho.jpg",
      audioPath: "audio/Aankhon Aankhon.mp3",
    ),
    Song(
      songName: "Angreji Beat",
      artistName: "Honey Singh,Gippy Grewal",
      songImage: "assets/image/angreji_beat.jpg",
      audioPath: "audio/angreji_beat.mp3",
    ),
    Song(
      songName: "Birthday Bash",
      artistName: "Honey Singh",
      songImage: "assets/image/birthday_bash.jpg",
      audioPath: "audio/Birthday Bash.mp3",
    ),

    Song(
      songName: "Brown Rung",
      artistName: "Honey Singh",
      songImage: "assets/image/brown_rung.jpg",
      audioPath: "audio/Brown Rung.mp3",
    ),
    Song(
      songName: "Goliyan",
      artistName: "Honey Singh,Diljit Dosanjh",
      songImage: "assets/image/goliyan.jpg",
      audioPath: "audio/Goliyan.mp3",
    ),
    Song(
      songName: "Haye Mera Dil",
      artistName: "Honey Singh,Alfaaz",
      songImage: "assets/image/haye mera dil.jpg",
      audioPath: "audio/Haye Mera Dil.mp3",
    ),
    Song(
      songName: "Jaan Mangdi",
      artistName: "Honey Singh,Jassi Sidhu",
      songImage: "assets/image/jaan mangdi.jpg",
      audioPath: "audio/jaan Mangdi.mp3",
    ),
    Song(
      songName: "Main Sharabi",
      artistName: "Honey Singh,Imran",
      songImage: "assets/image/main sharabi.jpg",
      audioPath: "audio/Main Sharabi.mp3",
    ),
    Song(
      songName: "Panga",
      artistName: "Honey Singh,Diljit Dosanjh",
      songImage: "assets/image/panga.jpg",
      audioPath: "audio/Panga.mp3",
    ),
    Song(
      songName: "Shiftaan",
      artistName: "Honey Singh,Money Aujila",
      songImage: "assets/image/shiftaan.jpg",
      audioPath: "audio/Shiftaan.mp3",
    ),
    Song(
      songName: "One Thousand Miles",
      artistName: "Honey Singh",
      songImage: "assets/image/thousand miles.jpg",
      audioPath: "audio/One Thousand Miles.mp3",
    ),
    Song(
      songName: "Yaar Bathere",
      artistName: "Honey Singh,Alfaaz",
      songImage: "assets/image/yaar bhatere.jpg",
      audioPath: "audio/Yaar Bathere.mp3",
    ),
    Song(
      songName: "Bring Me Back",
      artistName: "Honey Singh",
      songImage: "assets/image/image-3.jpg",
      audioPath: "audio/song-3.mp3",
    ),
  ];

  int? _currentSongIndex;

  final AudioPlayer _audioPlayer = AudioPlayer();
  Duration _currentDuration = Duration.zero;
  Duration _totalDuration = Duration.zero;
  bool _isShuffle = false;
  bool _isRepeat = false;

  PlaylistProvider() {
    listenToDuration();
  }

  bool _isPlaying = false;

  void play() async{
    final String path = _playlist[currentSongIndex!].audioPath;
    await _audioPlayer.stop();
    await _audioPlayer.play(AssetSource(path));
    _isPlaying = true;
    notifyListeners();
  }

  void pause() async{
    await _audioPlayer.pause();
    _isPlaying = false;
    notifyListeners();
  }

  void resume() async {
    await _audioPlayer.resume();
    _isPlaying = true;
    notifyListeners();
  }


  void pauseOrResume() async{
    if(_isPlaying){
      pause();
    }
    else{
      resume();
    }
    notifyListeners();
  }

  void seek(Duration position) async{
    await _audioPlayer.seek(position);
    notifyListeners();
  }

  void nextSong() {
    if (_playlist.isEmpty) return;

    if (_isShuffle) {
      final random = List<int>.generate(_playlist.length, (i) => i)..remove(_currentSongIndex);
      random.shuffle();
      currentSongIndex = random.first;
    } else {
      if (_currentSongIndex != null && _currentSongIndex! < _playlist.length - 1) {
        currentSongIndex = _currentSongIndex! + 1;
      } else {
        currentSongIndex = 0;
      }
    }
  }


  void prevSong() async{
    if(_currentSongIndex != null){
      if(_currentDuration.inSeconds > 2){
        seek(Duration.zero);
      }
      else{
        if(_currentSongIndex! > 1){
          currentSongIndex = _currentSongIndex! - 1;
        }
        else{
          currentSongIndex = _playlist.length - 1;
        }
      }
    }
  }

  void listenToDuration(){
    _audioPlayer.onDurationChanged.listen((newDuration){
      _totalDuration = newDuration;
      notifyListeners();
    });

    _audioPlayer.onPositionChanged.listen((newPosition){
      _currentDuration = newPosition;
      notifyListeners();
    });

    _audioPlayer.onPlayerComplete.listen((event) {
      if (_isRepeat) {
        seek(Duration.zero);
        play(); // replay the current song
      } else {
        nextSong(); // go to next or shuffle
      }
    });
  }

  void toggleLike(int index) {
    _playlist[index].isFav = !_playlist[index].isFav;
    notifyListeners();
  }

  void toggleShuffle() {
    _isShuffle = !_isShuffle;
    notifyListeners();
  }

  void toggleRepeat() {
    _isRepeat = !_isRepeat;
    notifyListeners();
  }

  List<Song> get playlist => _playlist;
  int? get currentSongIndex => _currentSongIndex;
  bool get isPlaying => _isPlaying;
  Duration get currentDuration => _currentDuration;
  Duration get totalDuration => _totalDuration;
  bool get isShuffle => _isShuffle;
  bool get isRepeat => _isRepeat;


  set currentSongIndex(int? newIndex){
    _currentSongIndex = newIndex;
    if(newIndex != null){
      play();
    }
    notifyListeners();
  }
}
