import '../models/video_model.dart';
import 'package:youtube_explode_dart/youtube_explode_dart.dart';

class VideoPresenter {

  final List<VideoModel> _videos = [];

  List<VideoModel> get video => _videos;

  Future<void> loadvideos() async {
    final videos = await VideoModel.loadvideorecords();

    //For videos that should in all Users videos
    if(videos.isEmpty){

      await VideoModel.addvideo('https://www.youtube.com/watch?v=U0YdO6zGSHk', 'Top 10 Most Common Job Interview Questions ANSWERED');
      videos.add(VideoModel(video_id: 'https://www.youtube.com/watch?v=U0YdO6zGSHk', video_title: 'Top 10 Most Common Job Interview Questions ANSWERED'));

      await VideoModel.addvideo('https://www.youtube.com/watch?v=ERJh8mZR5Rs', 'The Top Paying Tech Companies');
      videos.add(VideoModel(video_id: 'https://www.youtube.com/watch?v=ERJh8mZR5Rs', video_title: 'The Top Paying Tech Companies'));

      await VideoModel.addvideo('https://www.youtube.com/watch?v=rw4s4M3hFfs', 'Google Coding Interview With A Normal Software Engineer');
      videos.add(VideoModel(video_id: 'https://www.youtube.com/watch?v=rw4s4M3hFfs', video_title: 'Google Coding Interview With A Normal Software Engineer'));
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

    _videos.add(VideoModel(video_id: videoid, video_title: title));
    await VideoModel.addvideo(videoid, title);
  }

  Future<void> deletevideo(VideoModel id) async {
    _videos.removeWhere((item) => item.video_id == id.video_id);
    await VideoModel.removevideo(id.video_id);
  }
}