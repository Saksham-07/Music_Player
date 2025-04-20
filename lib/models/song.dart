class Song{
  String id;
  final String songName;
  final String artistName;
  final String songImage;
  final String audioPath;
  bool isFav;
  bool isShuffle;
  bool isRepeat;

  Song({
    this.id = '',
    required this.songName,
    required this.artistName,
    required this.songImage,
    required this.audioPath,
    this.isFav = false,
    this.isShuffle = false,
    this.isRepeat = false,
  });

}