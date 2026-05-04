import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class GoalModel {
  String goalname;
  String goaldescription;
  String? userID;
  bool iscomplete;
  bool shorttermgoal;

  GoalModel({
    required this.goalname,
    required this.goaldescription,
    this.userID,
    this.iscomplete = false,
    this.shorttermgoal = false,
  });

  static final _firestore = FirebaseFirestore.instance;
  static final _auth = FirebaseAuth.instance;

  static Future<List<GoalModel>> loadgoals() async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return [];

    final snapshot = await _firestore
      .collection('goals')
      .where('userID', isEqualTo: userId)
      .get();

    return snapshot.docs.map((doc) {
      final data = doc.data();
      return GoalModel(
        goalname: data['goalname'] ?? '',
        goaldescription: data['goaldescription'] ?? '',
        iscomplete: data['iscomplete'] ?? false,
        shorttermgoal: data['shorttermgoal'] ?? false,
        userID: data['userID'] ?? '',
      );
    }).toList();
  }

  static Future<void> updatecomplete(GoalModel goal, String goalname, bool complete) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return;

    var result = await _firestore
    .collection('goals')
    .where('goalname', isEqualTo: goalname)
    .limit(1)
    .get();

    for (var doc in result.docs) {
      await doc.reference.set({
        'shorttermgoal' : goal.shorttermgoal,
        'userID' : userId,
        'goaldescription' : goal.goaldescription,
        'goalname' : goalname,
        'iscomplete' : goal.iscomplete,
      });
    }  
  }

  static Future<void> updateshortterm(GoalModel goal, String goalname, bool shortterm) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return;

    var result = await _firestore
    .collection('goals')
    .where('goalname', isEqualTo: goalname)
    .limit(1)
    .get();

    for (var doc in result.docs) {
      await doc.reference.set({
        'shorttermgoal' : goal.shorttermgoal,
        'userID' : userId,
        'goaldescription' : goal.goaldescription,
        'goalname' : goalname,
        'iscomplete' : shortterm,
      });
    }  
  }

  static Future<void> addgoal(String goalname, String goaldescription, bool shortterm) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return;
    
    await _firestore.collection('goals').add({
      'userID' : userId,
      'goaldescription' : goaldescription,
      'goalname' : goalname,
      'shorttermgoal' : shortterm,
    });
  }
  
  static Future<void> removegoal(String goalname) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return;

    var result = await _firestore
    .collection('goals')
    .where('goalname', isEqualTo: goalname)
    .limit(1)
    .get();

    for (var doc in result.docs) {
      await doc.reference.delete();
    }
  }
}