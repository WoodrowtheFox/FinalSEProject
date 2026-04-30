import 'package:finaleproject/models/sound_model.dart';

class SoundPresenter {

  final List<SoundModel> _songs = [];

  List<SoundModel> get song => _songs;

  Future<void> loadsongs() async {
    final song = await SoundModel.loadvideorecords();

    //For videos that should in all Users videos
    if(song.isEmpty){
      song.add(SoundModel(sound_id: 'https://sound-effects-media.bbcrewind.co.uk/mp3/NHU05080067.mp3', sound_title: 'Ocean Waves'));
    }
    _songs
    ..clear()
    ..addAll(song);
  }

  Future<void> addsong(String songid, String songtitle) async {
    _songs.add(SoundModel(sound_id: songid, sound_title: songtitle));
    await SoundModel.addvideo(songid, songtitle);
  }

  Future<void> deletesong(String id) async {
    _songs.removeWhere((item) => item.sound_id == id);
    await SoundModel.removevideo(id);
  }

  void setDuration(int index, Duration duration) {
    _songs[index].duration = duration;
  }

  void setPosition(int index, Duration position) {
    _songs[index].position = position;
  }

  String formatduration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);
    return "${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";
  }
}