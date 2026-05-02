import 'dart:async';
import 'package:finaleproject/models/video_model.dart';
import 'package:finaleproject/presenters/video_presenter.dart';
import 'package:flutter/services.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class VideoView extends StatefulWidget{
  const VideoView({super.key});

  @override
  State<VideoView> createState() => _Videos();
}

final VideoPresenter videoPresenter = VideoPresenter();

class _Videos extends State<VideoView> {
  bool _isLoading = true;

  int temp = 0;
  List<int> min = List.generate(600, (index) => index + 1);

  final youtube = TextEditingController();
  String? videoid;
  VideoModel? deleteid;

  List<YoutubePlayerController> thumbnails = [];

  @override
  void initState() {
    super.initState();
    FirebaseAuth.instance.authStateChanges().firstWhere((user) => user != null);
    loadvideos();
  }

  @override
  void dispose() {
  for (var controller in thumbnails) {
    controller.dispose();
  }
  super.dispose();
}

  Future<void> loadvideos() async {
    try {
      await videoPresenter.loadvideos();

      for(var controller in thumbnails){
        controller.dispose();
      }

      thumbnails.clear();

      final videos = videoPresenter.video;
      if(videos.isNotEmpty){
      for(VideoModel i in videoPresenter.video){
        String? id = YoutubePlayer.convertUrlToId(i.video_id);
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
  void _addavideo() {
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
        return AlertDialog(
          title: const Text('Add a new video?'),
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
                    hintText: 'Please Enter the Video URL',
                    contentPadding: EdgeInsets.symmetric(vertical: 20.0, horizontal: 10.0),
                  ),
                  onChanged: (value){
                    videoid = value;
                  }
                ),
              TextButton(
              onPressed: () async{
                  await videoPresenter.addvideo(videoid ?? '');
                  await loadvideos();
                  setState((){});
                  Navigator.pop(context);
              },
              child: const Text('Add Your Video'),
            ),
            TextButton(
              onPressed: () {Navigator.pop(context);},
              child: const Text('Cancel'),
            ),
            ],
        ),
        ));
      },
    );
  });
  }

  void _removevideo() {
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
                child : DropdownButton<VideoModel>(
                hint: const Text(
                  'Which Video do you want to Remove?',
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
                    const DropdownMenuItem<VideoModel>(
                      value: null,
                      child: Text('Please select the video title'),
                    ),
                    ...videoPresenter.video.map(
                      (name) => DropdownMenuItem(value: name, child: Text(name.video_title)),
                    ),
                  ],
                ),),
              TextButton(
              onPressed: () async{
                  await videoPresenter.deletevideo(deleteid ?? VideoModel(video_id: "", video_title: ""));
                  await loadvideos();
                  setState((){});
                  deleteid = null;
                  Navigator.pop(context);
              },
              child: const Text('Delete Video'),
            ),
            TextButton(
              onPressed: () {Navigator.pop(context);},
              child: const Text('Cancel'),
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
            title: Text('How many minutes would you like your video to play?'),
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
      appBar: AppBar(title: const Text('Your Videos'),
      actions: [
        IconButton(
          icon: const Icon(
            Icons.add
          ),
          onPressed: () => _addavideo(),
          ),
        IconButton(
          icon: const Icon(
            Icons.delete_forever
          ),
          onPressed: () => _removevideo(),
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
          final title = videoPresenter.video[index].video_title;
          final String? thumbID = YoutubePlayer.convertUrlToId(video_url);

          if (thumbID == null || thumbID.isEmpty) {
            return const ListTile(
            leading: Icon(Icons.error),
            title: Text("Invalid Video URL"),
            );
          }
          return ElevatedButton.icon(
          onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (context) => YoutubePlay(video_url: video_url))),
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
        heroTag: 'video_view',
        onPressed: () => settimer(),
        backgroundColor: Theme.of(context).colorScheme.primary,
        child: Icon(Icons.alarm),
      ),
    );
  }
}

class YoutubePlay extends StatefulWidget {
  const YoutubePlay({super.key, required this.video_url});

  final String video_url;

  @override
  State<YoutubePlay> createState() => Player();
}

class Player extends State<YoutubePlay> {
  late YoutubePlayerController _controller;

  @override
  void initState(){
    super.initState();

    final String? videoid = YoutubePlayer.convertUrlToId(widget.video_url);

  
  _controller = YoutubePlayerController(
    initialVideoId: videoid ?? '',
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