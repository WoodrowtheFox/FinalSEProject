import 'package:finaleproject/models/sound_model.dart';

class SoundPresenter {

  final List<SoundModel> _songs = [];

  List<SoundModel> get song => _songs;

  Future<void> loadsongs() async {
    final song = await SoundModel.loadvideorecords();

    //For videos that should in all Users videos
    if(song.isEmpty){
      await SoundModel.addsound('https://sound-effects-media.bbcrewind.co.uk/mp3/NHU05080067.mp3', 'Ocean Waves');
      song.add(SoundModel(sound_id: 'https://sound-effects-media.bbcrewind.co.uk/mp3/NHU05080067.mp3', sound_title: 'Ocean Waves'));

      await SoundModel.addsound('https://rogers.simplecastaudio.com/9790b839-0f17-41d1-9ef0-6ca59da63606/episodes/d060af6a-3231-44d1-886c-79e2aa2b66e8/audio/128/default.mp3/default.mp3_ywr3ahjkcgo_77f90234c91bf75f433518e8959dd091_7557989.mp3?aid=rss_feed&awCollectionId=9790b839-0f17-41d1-9ef0-6ca59da63606&awEpisodeId=d060af6a-3231-44d1-886c-79e2aa2b66e8&feed=nvnwy_Tj&hash_redirect=1&x-total-bytes=7557989&x-ais-classified=streaming&x-access-range=0-&listeningSessionID=0CD_382_119__b3df4fa246cc08991a3232e3c27d30ed169208d6', 'Pep Talk');
      song.add(SoundModel(sound_id: 'https://rogers.simplecastaudio.com/9790b839-0f17-41d1-9ef0-6ca59da63606/episodes/d060af6a-3231-44d1-886c-79e2aa2b66e8/audio/128/default.mp3/default.mp3_ywr3ahjkcgo_77f90234c91bf75f433518e8959dd091_7557989.mp3?aid=rss_feed&awCollectionId=9790b839-0f17-41d1-9ef0-6ca59da63606&awEpisodeId=d060af6a-3231-44d1-886c-79e2aa2b66e8&feed=nvnwy_Tj&hash_redirect=1&x-total-bytes=7557989&x-ais-classified=streaming&x-access-range=0-&listeningSessionID=0CD_382_119__b3df4fa246cc08991a3232e3c27d30ed169208d6', sound_title: 'Pep Talk'));
    }
    _songs
    ..clear()
    ..addAll(song);
  }

  Future<void> addsong(String songid, String songtitle) async {
    _songs.add(SoundModel(sound_id: songid, sound_title: songtitle));
    await SoundModel.addsound(songid, songtitle);
  }

  Future<void> deletesong(SoundModel id) async {
    _songs.removeWhere((item) => item.sound_id == id.sound_id);
    await SoundModel.removesound(id.sound_id);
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