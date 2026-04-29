import '../models/video_model.dart';
import 'package:youtube_explode_dart/youtube_explode_dart.dart';

class VideoPresenter {

  final List<VideoModel> _videos = [];

  List<VideoModel> get video => _videos;

  Future<void> loadvideos() async {
    final videos = await VideoModel.loadvideorecords();

    //For videos that should in all Users videos
    if(videos.isEmpty){
      videos.add(VideoModel(video_ids: ['https://www.youtube.com/watch?v=t0kACis_dJE', 'https://www.youtube.com/watch?v=aSbz27tynn8'], video_titles: ['6 tips for better sleep | Sleeping with Science, a TED series',
      'Zora\'s Domain [12 Hours] - Zelda Ocarina of Time']));
    }
    _videos
    ..clear()
    ..addAll(videos);
  }

  Future<void> addvideo(String videoid) async {
  String title = "Unknown Title";
  var yt = YoutubeExplode();
  try {

    var video = await yt.videos.get(videoid); 
    title = video.title;
  } catch (e) {
  } finally {
    yt.close();}

    if (_videos.isEmpty) {
    await VideoModel.addvideo([videoid], [title]);
  } else {
    _videos[0].video_ids.add(videoid);
    _videos[0].video_titles.add(title);
    await VideoModel.addvideo(_videos[0].video_ids, _videos[0].video_titles);
  }}

  Future<void> deletevideo(String id) async {
    await _videos[0].removevideo(id);
  }
}