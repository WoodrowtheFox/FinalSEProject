import 'dart:async';
import 'package:finaleproject/models/sound_model.dart';
import 'package:finaleproject/presenters/sound_presenter.dart';
import 'package:flutter/services.dart';
import 'package:just_audio/just_audio.dart';
import 'package:flutter/material.dart';

class SoundView extends StatefulWidget{
  const SoundView({super.key});

  @override
  State<SoundView> createState() => _Sound();
}

final SoundPresenter soundPresenter = SoundPresenter();

class _Sound extends State<SoundView> {

  AudioPlayer sound_player = AudioPlayer();

  bool _isLoading = true;

  final soundurl = TextEditingController();
  final soundtitle = TextEditingController();

  String? url;
  String? title;

  int temp = 0;
  List<int> min = List.generate(600, (index) => index + 1);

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
  void dispose() {
    for(SoundModel i in soundPresenter.song){
      i.soundplayer.dispose();
    }
    super.dispose();
  }
  @override
  void initState() {
    super.initState();
    loadsound();
  }

  Future<void> loadsound() async {
    try {
      await soundPresenter.loadsongs();

      for(SoundModel i in soundPresenter.song){
        i.soundplayer.positionStream.listen((p){setState(() => i.position = p);});

        i.soundplayer.durationStream.listen((d){setState(() => i.duration = d!);});

        i.soundplayer.playerStateStream.listen((state){
        if(state.processingState == ProcessingState.completed){
          setState(() {
            i.position = Duration.zero;
          });
          i.soundplayer.pause();
          i.soundplayer.seek(i.position);
        }
      });
    }}
     catch (e) {} 
     finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void addsound(){
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
        return AlertDialog(
          title: const Text('Add a new Song?'),
          content: SizedBox(
            height: 150,
            width: 75, 
            child: ListView(
            children: <Widget>[
              TextField(
                  controller: soundurl,
                  autofocus:  true,
                  decoration: 
                  const InputDecoration(
                    hintText: 'Please Enter the Song URL',
                    contentPadding: EdgeInsets.symmetric(vertical: 20.0, horizontal: 10.0),
                  ),
                  onChanged: (value){
                    url = value;
                  }
                ),
              TextField(
                  controller: soundtitle,
                  autofocus:  true,
                  decoration: 
                  const InputDecoration(
                    hintText: 'Please Enter the Song URL',
                    contentPadding: EdgeInsets.symmetric(vertical: 20.0, horizontal: 10.0),
                  ),
                  onChanged: (value){
                    title = value;
                  }
                ),
              TextButton(
              onPressed: () async{
                  await soundPresenter.addsong(url ?? '', title ?? '');
                  await loadsound();
                  setState((){});
                  Navigator.pop(context);
              },
              child: const Text('Add Your Sound'),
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

  void removesound() {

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
    final sounds = soundPresenter.song;
    return Scaffold(
      appBar: AppBar(title: const Text('Sounds'),
      actions: [
        IconButton(
          icon: const Icon(
            Icons.add
          ),
          onPressed: () => addsound(),
          ),
        IconButton(
          icon: const Icon(
            Icons.delete_forever
          ),
          onPressed: () => removesound(),
          ),
          ],
        ),
      body: 
        _isLoading
        ? const Center(child: CircularProgressIndicator())
        : ListView.separated(
        separatorBuilder: (context, index) => const SizedBox(height: 30),
        itemCount: sounds.length,
        itemBuilder: (context, index){
          sound_player = sounds[index].soundplayer;
          return SizedBox(
            height: 200,
            child: ListView(
              children: [
                Text(sounds[index].sound_title),
                Text(soundPresenter.formatduration(sounds[index].position)),
                Slider(
                min: 0.0,
                max: sounds[index].duration.inSeconds.toDouble(),
                value: sounds[index].position.inSeconds.toDouble(), 
                onChanged:  handlesoundseek),
                Text(soundPresenter.formatduration(sounds[index].duration)),
                IconButton(
                onPressed: playsound, icon: Icon(sounds[index].soundplayer.playing ? Icons.pause : Icons.play_arrow)),],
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