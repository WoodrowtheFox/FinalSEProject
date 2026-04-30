import 'package:finaleproject/presenters/sound_model.dart';

class SoundPresenter {

  final List<SoundModel> _songs = [];

  List<SoundModel> get song => _songs;

  Future<void> loadsongs() async {
    final song = await SoundModel.loadvideorecords();

    //For videos that should in all Users videos
    if(song.isEmpty){
      song.add(SoundModel(sound_ids: ['https://sound-effects-media.bbcrewind.co.uk/mp3/NHU05080067.mp3'], sound_titles: ['Ocean Waves']));
    }
    _songs
    ..clear()
    ..addAll(song);
  }

  Future<void> addsong(String songid, String songtitle) async {
    if (_songs.isEmpty) {
    await SoundModel.addvideo([songid], [songtitle]);
  } else {
    _songs[0].sound_ids.add(songid);
    _songs[0].sound_titles.add(songtitle);
    await SoundModel.addvideo(_songs[0].sound_ids, _songs[0].sound_titles);
  }}

  Future<void> deletesong(String id) async {
    await _songs[0].removevideo(id);
  }
}