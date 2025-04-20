import 'dart:io';

import 'package:flutter/material.dart';
import 'package:music/FavSong/FavSongMenu.dart';
import 'package:music/SongPage/PlayMusic.dart';
import 'package:music/models/playlist_provider.dart';
import 'package:music/theme/theme_provider.dart';
import 'package:provider/provider.dart';

import '../models/song.dart';


class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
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
      drawer: Drawer(
        child: Container(
            color: Theme.of(context).colorScheme.secondary,
            child: ListView(
                children: <Widget>[
                  DrawerHeader(
                      padding: EdgeInsets.zero,
                      child: Container(
                        color: Colors.grey,
                        child: Center(child: Text("M E N U",style: TextStyle(
                            color: isDark ? Colors.white : Colors.black,
                            fontWeight: FontWeight.bold
                        ),),
                        ),
                      ),
                  ),
                  GestureDetector(
                    onTap: ()=>
                        setState(() {
                          if(!isDark) {
                            isDark = true;
                          }
                          else{
                            isDark = false;
                          }
                          Provider.of<ThemeProvider>(context, listen: false).toggle();
                        }),
                    child: ListTile(
                      title: Text(isDark ? 'Dark Mode' : 'Light Mode',style: TextStyle(
                          color: isDark ? Colors.white : Colors.black,
                          fontWeight: FontWeight.lerp(FontWeight.normal, FontWeight.bold, 0.8)
                      ),),
                     trailing:
                      GestureDetector(
                          onTap: ()=>
                              setState(() {
                                if(!isDark) {
                                  isDark = true;
                                }
                                else{
                                  isDark = false;
                                }
                                Provider.of<ThemeProvider>(context, listen: false).toggle();
                              }),
                          child:
                          Icon(
                            !isDark ? Icons.light_mode : Icons.dark_mode_sharp,
                            color: !isDark ? Colors.black : Colors.white,
                          )
                      ),
                    ),
                  ),
                  ListTile(
                    title: Text('Fav Songs',style: TextStyle(
                      color: isDark ? Colors.white : Colors.black,
                      fontWeight: FontWeight.lerp(FontWeight.normal, FontWeight.bold, 0.8)
                    ),),
                    trailing: Icon(Icons.favorite,color: Colors.red,),
                    onTap: ()=> Navigator.push(context, MaterialPageRoute(builder: (context)=> FavMenu(title: 'FavSongs'))),
                  )
                ]
            )
        ),
      ),
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.secondary,
        title: Text("P L A Y L I S T",style: TextStyle(
          color: isDark ? Colors.white : Colors.black,
          fontSize: 17
        ),),
        leading: GestureDetector(child: Icon(Icons.arrow_back),onTap: ()=> exit(0),),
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
         final List<Song> playlists = value.playlist;
         return ListView.builder(
           itemCount: playlists.length,
           itemBuilder: (context,index){
             final Song song = playlists[index];
             return ListTile(
               title: Text(song.songName,style: TextStyle(
                   color: isDark ? Colors.white : Colors.black,
               ),),
               subtitle: Text(song.artistName,style: TextStyle(
                 color: isDark ? Colors.white : Colors.black,
               ),),
               leading: Image.asset(song.songImage),
               onTap: ()=> goToSong(index),
             );
           },
         );
       }
       ),
    );
  }
}
