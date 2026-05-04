import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class VideoModel {
  String video_id;
  String video_title;
  String? userID;

  VideoModel({
    required this.video_id,
    required this.video_title,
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
        video_id: data['video_id'] ?? '',
        video_title: data['video_title'] ?? '',
        userID: data['userID'] ?? '',
      );
    }).toList();
  }

  static Future<void> addvideo(String video_id, String video_title) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return;
    
    await _firestore.collection('youtube_ids').doc(userId).set({
      'userID' : userId,
      'video_id' : video_id,
      'video_title' : video_title,
    });
  }
  static Future<void> removevideo(String id) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return;

    var result = await _firestore
    .collection('youtube_ids')
    .where('video_id', isEqualTo: id)
    .where('userID', isEqualTo: userId)
    .limit(1)
    .get();

    for (var doc in result.docs) {
      await doc.reference.delete();
    }
  }
}