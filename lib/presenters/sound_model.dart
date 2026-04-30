import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SoundModel {
  List<String> sound_ids;
  List<String> sound_titles;
  String? userID;

  SoundModel({
    required this.sound_ids,
    required this.sound_titles,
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
        sound_ids: List<String>.from(data['sound_ids'] ?? []),
        sound_titles: List<String>.from(data['sound_titles'] ?? []),
        userID: data['userID'] ?? '',
      );
    }).toList();
  }

  static Future<void> addvideo(List<String> sound_ids, List<String> sound_titles) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return;
    
    await _firestore.collection('sounds').doc(userId).set({
      'userID' : userId,
      'sound_ids' : sound_ids,
      'sound_titles' : sound_titles,
    });
  }
  Future<void> removevideo(String id) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return;
    int index = sound_titles.indexOf(id);
    
    if(index > -1){
      sound_ids.removeAt(index);
      sound_titles.removeAt(index);
    }
  
    await _firestore.collection('sounds').doc(userId).set({
      'userID' : userId,
      'sound_ids' : sound_ids,
      'sound_titles' : sound_titles,
    });
  }
}