
import 'package:finaleproject/views/theme_state.dart';
import 'package:flutter/material.dart';

import '../models/profile_model.dart';

class ProfilePresenter {

  ProfileModel _profile = ProfileModel();

  ProfileModel get profile => _profile;

  Future<void> loadProfile() async {
    final profile = await ProfileModel.fetchUserData();
    _profile = profile;
  }

  //THIS SHOULD ONLY BE USED IF A USER IS NEW
  Future<void> addProfile(String name) async {
    await ProfileModel.addProfile(name);
    _profile = ProfileModel(name: name);
  }

  Future<void> updatename(String name) async{
    await ProfileModel.updatename(name);
    _profile.name = name;
  }

  Future<void> updateimage(String url) async {
      ProfileModel.updateimageurl(url);
    _profile.url = url;
  }

  Future<void> togglenotification(bool Notification) async {
      ProfileModel.togglenotification(Notification);
    _profile.Notification = Notification;
  }

  Future<void> togglelightmode(bool isDark) async {
      ProfileModel.togglelightmode(isDark);
    themeNotifier.value = isDark ? ThemeMode.dark : ThemeMode.light;
    _profile.lightmode = isDark;
  }
}