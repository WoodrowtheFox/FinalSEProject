import 'dart:async';
import 'package:finaleproject/presenter/sound_presenter.dart';
import 'package:flutter/services.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class SoundView extends StatefulWidget{
  const SoundView({super.key});

  @override
  State<SoundView> createState() => _Sound();
}

final SoundPresenter soundPresenter = SoundPresenter();

class _Sound extends State<SoundView> {
  bool _isLoading = true;

  int temp = 0;
  List<int> min = List.generate(600, (index) => index + 1);

  final youtube = TextEditingController();
  String? soundid;
  String? deleteid;

  List<YoutubePlayerController> thumbnails = [];

  @override
  void initState() {
    super.initState();
    FirebaseAuth.instance.authStateChanges().firstWhere((user) => user != null);
    loadsongs();
  }

  @override
  void dispose() {
  for (var controller in thumbnails) {
    controller.dispose();
  }
  super.dispose();
}

  Future<void> loadsongs() async {
    try {
      await soundPresenter.loadsongs();

      for(var controller in thumbnails){
        controller.dispose();
      }

      thumbnails.clear();

      final videos = soundPresenter.song;
      if(videos.isNotEmpty){
      for(String i in soundPresenter.song[0].sound_ids){
        String? id = YoutubePlayer.convertUrlToId(i);
        var controller = YoutubePlayerController(initialVideoId: id ?? '', flags: YoutubePlayerFlags(autoPlay: false, mute: false));
        controller.addListener(() {
          if (mounted && controller.metadata.title.isNotEmpty) {
            setState(() {});
          }
        });
        
        thumbnails.add(controller);
    }
    Future.delayed(const Duration(seconds: 5), () {
        if (mounted) setState(() {});
      });
    }
    } catch (e) {
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }
  void _addsound() {
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
        return AlertDialog(
          title: const Text('Add a new song?'),
          content: SizedBox(
            height: 150,
            width: 75, 
            child: ListView(
            children: <Widget>[
              TextField(
                  controller: youtube,
                  autofocus:  true,
                  decoration: 
                  const InputDecoration(
                    hintText: 'Please Enter the Song URL',
                    contentPadding: EdgeInsets.symmetric(vertical: 20.0, horizontal: 10.0),
                  ),
                  onChanged: (value){
                    soundid = value;
                  }
                ),
              TextButton(
              onPressed: () async{
                  await soundPresenter.addsong(soundid ?? '');
                  await loadsongs();
                  setState((){});
                  Navigator.pop(context);
              },
              child: const Text('Add Your Video'),
            ),
            ],
        ),
        ));
      },
    );
  });
  }

  void _removesound() {
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
        return AlertDialog(
          title: const Text('Remove a Video'),
          content: SizedBox(
            height: 300,
            width: 75, 
            child: ListView(
            children: <Widget>[
              SizedBox(
                height: 30,
                width: 75,
                child : DropdownButton<String>(
                hint: const Text(
                  'Which Sound do you want to Remove?',
                  ),
                  isDense: true,
                  isExpanded: true,
                  value: deleteid,
                  onChanged: (value){
                    setDialogState(() {
                      deleteid = value;
                    });
                  },
                  items: [
                    const DropdownMenuItem<String>(
                      value: ' ',
                      child: Text('Please select the video title'),
                    ),
                    ...soundPresenter.song[0].sound_titles.map(
                      (name) => DropdownMenuItem(value: name, child: Text(name)),
                    ),
                  ],
                ),),
              TextButton(
              onPressed: () async{
                  await soundPresenter.deletesong(deleteid ?? '');
                  await loadsongs();
                  setState((){});
                  deleteid = null;
                  Navigator.pop(context);
              },
              child: const Text('Delete Sound'),
            ),
            ],
          ),
        ),
        );
      },
    );
  });
  }

  void handletimer() {
    SystemNavigator.pop();
  }

  void settimer() {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text('How many minutes would you like your sound to play?'),
            content: SizedBox(
              width: 75,
              height: 200,
              child: ListWheelScrollView(
              itemExtent: 50,
              onSelectedItemChanged: (value) {
                temp = value;
              }, 
              children: List.generate(600, (index) => Center(child: Text('$index', style: TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold,),)))
            )),
            actions: [
              TextButton(
                onPressed: () {
                  temp = min[temp];
                  Timer(Duration(minutes: temp), handletimer);
                  Navigator.of(context).pop();
                },
                child: Text('Set Time'),
              ),
              TextButton (
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text('Close')
              )
            ]
          );
        }      
      );
  }
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: const Text('Your Sounds'),
      actions: [
        IconButton(
          icon: const Icon(
            Icons.add
          ),
          onPressed: () => _addsound(),
          ),
        IconButton(
          icon: const Icon(
            Icons.delete_forever
          ),
          onPressed: () => _removesound(),
          ),
          ],
        ),
      body: 
        _isLoading
        ? const Center(child: CircularProgressIndicator())
        : ListView.separated(
        separatorBuilder: (context, index) => const SizedBox(height: 30),
        itemCount: thumbnails.length,
        itemBuilder: (context, index){
          final video_url = thumbnails[index].initialVideoId;
          final title = soundPresenter.song[0].sound_titles[index];
          final String? thumbID = YoutubePlayer.convertUrlToId(video_url);

          if (thumbID == null || thumbID.isEmpty) {
            return const ListTile(
            leading: Icon(Icons.error),
            title: Text("Invalid Video URL"),
            );
          }
          return ElevatedButton.icon(
          onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (context) => YoutubePlay(sound_url: video_url))),
          icon: SizedBox(
                width: 50,
                height: 50,
                child: InkWell(
                  child: Image.network(YoutubePlayer.getThumbnail(videoId: thumbID))),),
          label: Text(title,
                  style: TextStyle(
                  fontSize: 20.0, )),
          style: ElevatedButton.styleFrom(
              minimumSize: const Size.fromHeight(50),
              foregroundColor: Colors.black,
              backgroundColor: Theme.of(context).colorScheme.primary,
          ),
        );          
        },
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'sound_view',
        onPressed: () => settimer(),
        backgroundColor: Theme.of(context).colorScheme.primary,
        child: Icon(Icons.alarm),
      ),
    );
  }
}

class YoutubePlay extends StatefulWidget {
  const YoutubePlay({super.key, required this.sound_url});

  final String sound_url;

  @override
  State<YoutubePlay> createState() => Player();
}

class Player extends State<YoutubePlay> {
  late YoutubePlayerController _controller;

  @override
  void initState(){
    super.initState();

    final String? soundid = YoutubePlayer.convertUrlToId(widget.sound_url);

  
  _controller = YoutubePlayerController(
    initialVideoId: soundid ?? '',
    flags: YoutubePlayerFlags(
        autoPlay: true,
        mute: false,
    ),
  );
  }
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text(_controller.metadata.title),),
      body: YoutubePlayer(controller: _controller)
    );
  }
}