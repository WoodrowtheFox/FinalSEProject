import 'dart:async';
import 'dart:developer';
import 'package:finaleproject/presenters/sound_presenter.dart';
import 'package:flutter/services.dart';
import 'package:just_audio/just_audio.dart';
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
  final sound_player = AudioPlayer();

  String formatduration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);
    return "${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";
  }

  Duration position = Duration.zero;
  Duration duration = Duration.zero;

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
  void initState() {
    super.initState();

    sound_player.setUrl('https://sound-effects-media.bbcrewind.co.uk/mp3/NHU05080067.mp3');

    sound_player.positionStream.listen((p){setState(() => position = p);});

    sound_player.durationStream.listen((d){setState(() => duration = d!);});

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
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: const Text('Your Sounds'),),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ListView(
          children: [
            Text(formatduration(position)),
            Slider(
              min: 0.0,
              max: duration.inSeconds.toDouble(),
              value: position.inSeconds.toDouble(), 
              onChanged: handlesoundseek),
            Text(formatduration(duration)),
            IconButton(
              onPressed: playsound, icon: Icon(sound_player.playing ? Icons.pause : Icons.play_arrow)),
            
          ],
        ),
      )
        
    );
  }
}