import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:just_audio/just_audio.dart';

class SoundModel {
  String sound_id;
  String sound_title;
  Duration position = Duration.zero;
  Duration duration = Duration.zero;
  AudioPlayer soundplayer = AudioPlayer();
  String? userID;

  SoundModel({
    required this.sound_id,
    required this.sound_title,
    this.userID,
  });

  static final _firestore = FirebaseFirestore.instance;
  static final _auth = FirebaseAuth.instance;

  static Future<List<SoundModel>> loadvideorecords() async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return [];

    final snapshot = await _firestore
      .collection('sounds')
      .where('userID', isEqualTo: userId)
      .get();

    return snapshot.docs.map((doc) {
      final data = doc.data();
      return SoundModel(
        sound_id: data['sound_id'] ?? '',
        sound_title: data['sound_title'] ?? '',
        userID: data['userID'] ?? '',
      );
    }).toList();
  }

  static Future<void> addsound(String sound_id, String sound_title) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return;
    
    await _firestore.collection('sounds').add({
      'userID' : userId,
      'sound_id' : sound_id,
      'sound_title' : sound_title,
    });
  }
  static Future<void> removesound(String id) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return;

    var result = await _firestore
    .collection('sounds')
    .where('sound_id', isEqualTo: id)
    .where('userID', isEqualTo: userId)
    .limit(1)
    .get();

    for (var doc in result.docs) {
      await doc.reference.delete();
    }
  }
}