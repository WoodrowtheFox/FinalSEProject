import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ProfileModel {
  String name;
  String url;
  bool Notification;
  bool lightmode;

  ProfileModel({
    this.name = ' ',
    this.url = '',
    this.Notification = false,
    this.lightmode = true,
  });

  static final _firestore = FirebaseFirestore.instance;
  static final _auth = FirebaseAuth.instance;
  
  static Future<ProfileModel> fetchUserData() async {
    final userID = _auth.currentUser?.uid;
    if(userID == null) return ProfileModel();

    final doc = await _firestore.collection('profile').doc(userID).get();

  if (doc.exists) {
    final data = doc.data()!;
    return 
      ProfileModel(
        name: data['name'] ?? '',
        url: data['url'] ?? '',
        Notification: data['notifications'] ?? false,
        lightmode: data['lightmode'] ?? true,
      );
  }
  return ProfileModel();
}

  static Future<void> updateimageurl(String url) async{
    final userID = _auth.currentUser?.uid;
    if(userID == null) return;

     DocumentReference userRef = FirebaseFirestore.instance.collection('profile').doc(userID);

     await userRef.update({
      'url' : url
      });
  }

  static Future<void> updatename(String name) async{
    final userID = _auth.currentUser?.uid;
    if(userID == null) return;

     DocumentReference userRef = FirebaseFirestore.instance.collection('profile').doc(userID);

     await userRef.update({
      'name' : name
      });
  }

  static Future<void> togglenotification(bool Notification) async{
    final userID = _auth.currentUser?.uid;
    if(userID == null) return;

     DocumentReference userRef = FirebaseFirestore.instance.collection('profile').doc(userID);

     await userRef.update({
      'notifications' : Notification
      });
  }

  static Future<void> togglelightmode(bool lightmode) async{
    final userID = _auth.currentUser?.uid;
    if(userID == null) return;

     DocumentReference userRef = FirebaseFirestore.instance.collection('profile').doc(userID);

     await userRef.update({
      'lightmode' : !lightmode
      });
  }

  //THIS SHOULD ONLY BE USED IF A USER DOESNT HAVE AN ACCOUNT
  static Future<void> addProfile(String name) async {
    final userID = _auth.currentUser?.uid;
    if(userID == null) return;

    final doc = await _firestore.collection('profile').doc(userID).get();

    if(!doc.exists){
    await _firestore.collection('profile').doc(userID).set({
      'userID' : userID,
      'name': name,
      'url' : '',
      'notifications' : false,
      'lightmode' : true,
    });}
  }
}