import 'package:alarm/alarm.dart';

class AlarmModel {
  static const int alarmId = 1;


  static Future<void> setAlarm(DateTime dateTime) async {
  
    final alarmSettings = AlarmSettings( //configure the alarm settings, including the time, sound, vibration, and notification details
      id: alarmId,
      dateTime: dateTime,
      assetAudioPath: 'assets/alarm.mp3',
      loopAudio: true,
      vibrate: true,
      volumeSettings: VolumeSettings.fade(
        volume: 0.8,
        fadeDuration: Duration(seconds: 5),
      ),
      notificationSettings: NotificationSettings(
        title: 'Job Reminder',
        body: 'Time to check your applications!',
      ),
    );
    await Alarm.set(alarmSettings: alarmSettings);
  }

  static Future<void> cancelAlarm() async { //function to cancel the alarm or stop it if it's already ringing
    await Alarm.stop(alarmId);
  }
}