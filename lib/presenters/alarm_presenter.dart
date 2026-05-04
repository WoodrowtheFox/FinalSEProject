import '../models/alarm_model.dart';

class AlarmPresenter {
  Future<void> setAlarm(DateTime dateTime) async {
    await AlarmModel.setAlarm(dateTime);
  }

  Future<void> cancelAlarm() async {
    await AlarmModel.cancelAlarm();
  }
}