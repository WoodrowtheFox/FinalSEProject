import '../models/profile_model.dart';

class ProfilePresenter {

  final List<ProfileModel> _profile = [];

  List<ProfileModel> get profile => _profile;

  Future<void> loadProfile() async {
    final profile = await ProfileModel.fetchUserData();
    _profile
    ..clear()
    ..addAll(profile);
  }

  //THIS SHOULD ONLY BE USED IF A USER IS NEW
  Future<void> addProfile(String name) async {
    await ProfileModel.addProfile(name);
    _profile.add(ProfileModel(name: name));
  }

  Future<void> updatename(String name) async{
    await ProfileModel.updatename(name);
    _profile[0].name = name;
  }

  Future<void> updateimage(String url) async {
      ProfileModel.updateimageurl(url);
    _profile[0].url = url;
  }

  Future<void> togglenotification(bool Notification) async {
      ProfileModel.togglenotification(Notification);
    _profile[0].Notification = Notification;
  }

  Future<void> togglelightmode(bool lightmode) async {
      ProfileModel.togglelightmode(lightmode);
    _profile[0].lightmode = lightmode;
  }
}