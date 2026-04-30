import 'package:finaleproject/models/sound_model.dart';
import 'package:youtube_explode_dart/youtube_explode_dart.dart';

class SoundPresenter {

  final List<SoundModel> _songs = [];

  List<SoundModel> get song => _songs;

  Future<void> loadsongs() async {
    final song = await SoundModel.loadvideorecords();

    //For videos that should in all Users videos
    if(song.isEmpty){
      song.add(SoundModel(sound_ids: ['https://www.youtube.com/watch?v=t0kACis_dJE', 'https://www.youtube.com/watch?v=aSbz27tynn8'], sound_titles: ['6 tips for better sleep | Sleeping with Science, a TED series',
      'Zora\'s Domain [12 Hours] - Zelda Ocarina of Time']));
    }
    _songs
    ..clear()
    ..addAll(song);
  }

  Future<void> addsong(String songid) async {
  String title = "Unknown Title";
  var yt = YoutubeExplode();
  try {

    var song = await yt.videos.get(songid); 
    title = song.title;
  } catch (e) {
  } finally {
    yt.close();}

    if (_songs.isEmpty) {
    await SoundModel.addvideo([songid], [title]);
  } else {
    _songs[0].sound_ids.add(songid);
    _songs[0].sound_titles.add(title);
    await SoundModel.addvideo(_songs[0].sound_ids, _songs[0].sound_titles);
  }}

  Future<void> deletesong(String id) async {
    await _songs[0].removevideo(id);
  }
}