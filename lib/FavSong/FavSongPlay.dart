import 'package:flutter/material.dart';
import 'package:music/SongPage/BoxShadow.dart';
import 'package:music/models/playlist_provider.dart';
import 'package:provider/provider.dart';

class PlayFavSong extends StatefulWidget {
  const PlayFavSong({super.key});


  @override
  State<PlayFavSong> createState() => _PlayFavSongState();
}

class _PlayFavSongState extends State<PlayFavSong> {
  String formatTime(Duration duration){
    String sec = duration.inSeconds.remainder(60).toString().padLeft(2,'0');
    String time = "${duration.inMinutes}:$sec";

    return time;
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<PlaylistProvider>(
        builder: (context,value,child){
          final playlist = value.playlist.where((song) => song.isFav).toList();
          final currentSong = playlist[value.currentSongIndex ?? 0];
          return Scaffold(

            backgroundColor: Theme.of(context).colorScheme.surface,
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(left: 25.0,right: 25,bottom: 20),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(icon : Icon(Icons.arrow_back),color: Colors.black, onPressed: ()=> Navigator.pop(context)),
                        Text('S O N G',style: TextStyle(
                          fontFamily: 'tahoma',
                          fontSize: 18,
                        ),),
                        Builder(
                          builder: (context) {
                            return IconButton(
                              icon: Icon(Icons.menu),
                              onPressed: () => Scaffold.of(context).openDrawer(),
                            );
                          },
                        ),
                      ],
                    ),

                    SizedBox(height: 20,),
                    Center(
                      child: Column(
                        children: [
                          ShadowBox(
                            child: Column(
                              children: [
                                ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: Image.asset(
                                        currentSong.songImage
                                    )
                                ),
                                SizedBox(height: 16,),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(left: 12.0),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(currentSong.songName,style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                          ),),
                                          Text(currentSong.artistName,style: TextStyle(
                                            fontSize: 14,
                                          ),),
                                        ],
                                      ),
                                    ),
                                    IconButton(
                                      icon: Icon(
                                        currentSong.isFav ? Icons.favorite : Icons.favorite_border,
                                        color: currentSong.isFav ? Colors.red : Colors.grey,
                                      ),
                                      onPressed: () {
                                        value.toggleLike(value.currentSongIndex ?? 0);
                                      },
                                    )
                                  ],
                                )
                              ],
                            ),
                          ),
                          SizedBox(height: 30,),
                          Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 25),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(formatTime(value.currentDuration)),
                                    IconButton(
                                      icon: Icon(
                                        value.isShuffle ? Icons.shuffle_on_outlined : Icons.shuffle,
                                      ),
                                      onPressed: () {
                                        value.toggleShuffle();
                                      },
                                    ),

                                    IconButton(
                                      icon: Icon(
                                        value.isRepeat ? Icons.repeat_one_on_outlined : Icons.repeat_one,
                                      ),
                                      onPressed: () {
                                        value.toggleRepeat();
                                      },
                                    ),

                                    Text(formatTime(value.totalDuration)),
                                  ],
                                ),
                              ),
                              SliderTheme(
                                data: SliderTheme.of(context).copyWith(
                                    thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 0)
                                ),
                                child: Slider(
                                  value: value.currentDuration.inSeconds.toDouble(),
                                  min: 0,
                                  max: value.totalDuration.inSeconds.toDouble(),
                                  activeColor: Colors.orange,
                                  inactiveColor: Colors.grey,
                                  onChanged: (double sec){

                                  },
                                  onChangeEnd: (double sec){
                                    value.seek(Duration(seconds:sec.toInt()));
                                  },
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                  child: GestureDetector(
                                      onTap: ()=> value.prevSong(),
                                      child: ShadowBox(
                                          child: Icon(
                                              Icons.skip_previous
                                          )
                                      )
                                  )
                              ),
                              SizedBox(width: 10,),
                              Expanded(
                                  flex: 2,
                                  child: GestureDetector(
                                      onTap: ()=> value.pauseOrResume(),
                                      child: ShadowBox(
                                          child: Icon(
                                              value.isPlaying ?  Icons.pause : Icons.play_arrow
                                          )
                                      )
                                  )
                              ),
                              SizedBox(width: 10,),
                              Expanded(
                                  child: GestureDetector(
                                      onTap: ()=> value.nextSong(),
                                      child: ShadowBox(
                                          child: Icon(
                                              Icons.skip_next
                                          )
                                      )
                                  )
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }
    );
  }
}
