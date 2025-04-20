import 'dart:io';

import 'package:flutter/material.dart';
import 'package:music/SongPage/PlayMusic.dart';
import 'package:music/models/playlist_provider.dart';
import 'package:music/theme/theme_provider.dart';
import 'package:provider/provider.dart';

import '../models/song.dart';


class FavMenu extends StatefulWidget {
  const FavMenu({super.key, required this.title});

  final String title;

  @override
  State<FavMenu> createState() => _FavMenuState();
}

class _FavMenuState extends State<FavMenu> {
  late final dynamic playlistProvider;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    playlistProvider = Provider.of<PlaylistProvider>(context,listen: false);
  }

  void goToSong(int index){
    playlistProvider.currentSongIndex = index;

    Navigator.push(context, MaterialPageRoute(builder: (context)=> PlayMusic(),),);
  }

  bool isDark = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.secondary,
        title: Text("F A V   S O N G S",style: TextStyle(
            color: isDark ? Colors.white : Colors.black,
            fontSize: 17
        ),),
        leading: GestureDetector(child: Icon(Icons.arrow_back),onTap: ()=> Navigator.pop(context),),
        actions: [
          Builder(
            builder: (context) {
              return IconButton(
                icon: Icon(Icons.menu),
                onPressed: () => Scaffold.of(context).openDrawer(),
              );
            },
          ),

          // GestureDetector(
          //     onTap: ()=>
          //         setState(() {
          //           if(!isDark) {
          //             isDark = true;
          //           }
          //           else{
          //             isDark = false;
          //           }
          //           Provider.of<ThemeProvider>(context, listen: false).toggle();
          //         }),
          //     child:
          //     Icon(
          //       !isDark ? Icons.light_mode : Icons.dark_mode_sharp,
          //       color: !isDark ? Colors.black : Colors.white,
          //     )
          // ),
        ],
        actionsPadding: EdgeInsets.all(8),
      ),
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Consumer<PlaylistProvider>(builder: (context, value, child) {
        // Only get songs marked as favorite
        final List<Song> favPlaylists = value.playlist.where((song) => song.isFav).toList();

        return ListView.builder(
          itemCount: favPlaylists.length,
          itemBuilder: (context, index) {
            final Song song = favPlaylists[index];

            return ListTile(
              title: Text(
                song.songName,
                style: TextStyle(
                  color: isDark ? Colors.white : Colors.black,
                ),
              ),
              subtitle: Text(
                song.artistName,
                style: TextStyle(
                  color: isDark ? Colors.white : Colors.black,
                ),
              ),
              leading: Image.asset(song.songImage),
              onTap: () {
                // You need to get the actual index from the original playlist
                final int realIndex = value.playlist.indexOf(song);
                goToSong(realIndex);
              },
            );
          },
        );
      }
      ),
    );
  }
}
