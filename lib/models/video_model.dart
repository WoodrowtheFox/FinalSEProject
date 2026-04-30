import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class VideoModel {
  List<String> video_ids;
  List<String> video_titles;
  String? userID;

  VideoModel({
    required this.video_ids,
    required this.video_titles,
    this.userID,
  });

  static final _firestore = FirebaseFirestore.instance;
  static final _auth = FirebaseAuth.instance;

  static Future<List<VideoModel>> loadvideorecords() async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return [];

    final snapshot = await _firestore
      .collection('youtube_ids')
      .where('userID', isEqualTo: userId)
      .get();

    return snapshot.docs.map((doc) {
      final data = doc.data();
      return VideoModel(
        video_ids: List<String>.from(data['video_ids'] ?? []),
        video_titles: List<String>.from(data['video_titles'] ?? []),
        userID: data['userID'] ?? '',
      );
    }).toList();
  }

  static Future<void> addvideo(List<String> video_ids, List<String> video_titles) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return;
    
    await _firestore.collection('youtube_ids').doc(userId).set({
      'userID' : userId,
      'video_ids' : video_ids,
      'video_titles' : video_titles,
    });
  }
  Future<void> removevideo(String id) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return;
    int index = video_titles.indexOf(id);
    
    if(index > -1){
      video_ids.removeAt(index);
      video_titles.removeAt(index);
    }
  
    await _firestore.collection('youtube_ids').doc(userId).set({
      'userID' : userId,
      'video_ids' : video_ids,
      'video_titles' : video_titles,
    });
  }
}