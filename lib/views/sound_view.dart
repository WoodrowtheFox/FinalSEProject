import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'package:finaleproject/presenters/sound_presenter.dart';
import 'package:flutter/services.dart';
import 'package:just_audio/just_audio.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:youtube_explode_dart/youtube_explode_dart.dart';
import 'package:path_provider/path_provider.dart';

class SoundView extends StatefulWidget{
  const SoundView({super.key});

  @override
  State<SoundView> createState() => _Sound();
}

final SoundPresenter soundPresenter = SoundPresenter();

class _Sound extends State<SoundView> {
  final sound_player = AudioPlayer();

  Duration position = Duration.zero;
  Duration duration = Duration.zero;

  void getsound(String sound_url) async {
    var yt = YoutubeExplode();
    try {
    var video = await yt.videos.streamsClient.getManifest(sound_url); 
    if(!mounted){return;}

    final dir = await getApplicationDocumentsDirectory();
    final videoId = await yt.videos.get(sound_url).then((v) => v.id.value);
    final streamInfo = video.audioOnly.withHighestBitrate();
    final ext = streamInfo.container.name;
    final file = File('${dir.path}/$videoId.$ext');

    if(!file.existsSync()){
      final stream = yt.videos.streamsClient.get(video.audioOnly.withHighestBitrate());
      final fileStream = file.openWrite();
      await stream.pipe(fileStream);
      await fileStream.flush();
      await fileStream.close();
      debugPrint('File written, size: ${file.lengthSync()} bytes');
    }

    await sound_player.setFilePath(file.path);
    debugPrint('File loaded, duration: ${sound_player.duration}');
  } catch (e) {
    debugPrint('getsound error: $e');
  } finally {
    yt.close();}
  }

  @override
  void initState() {
    super.initState();

    getsound('https://www.youtube.com/watch?v=AIRI6T4lzss');

    sound_player.positionStream.listen((p){if (mounted) setState(() => position = p);});

    sound_player.durationStream.listen((d){
      if(d != null && mounted){
      setState(() => duration = d);}});

    sound_player.playerStateStream.listen((state){
      if(state.processingState == ProcessingState.completed){
        setState(() {
          position = Duration.zero;
        });
        sound_player.pause();
        sound_player.seek(position);
      }
    });
  }

  @override
  void dispose() {
    sound_player.dispose();
    super.dispose();
  }
  void playsound(){
    if(sound_player.playing){
      sound_player.pause();
    }
    else{
      sound_player.play();
    }
  }

  void handlesoundseek(double time){
    sound_player.seek(Duration(seconds: time.toInt()));
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: const Text('Your Sounds'),),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ListView(
          children: [
            Text('PlaceHolder'),
            Slider(
              min: 0.0,
              max: duration.inSeconds.toDouble(),
              value: position.inSeconds.toDouble(), 
              onChanged: handlesoundseek),
            Text('BottomPlaceholder'),
            IconButton(
              onPressed: () => setState(() {playsound();}), 
              icon: Icon(sound_player.playing ? Icons.pause : Icons.play_arrow)),
          ],
        ),
      )
        
    );
  }
}