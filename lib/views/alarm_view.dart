import 'package:flutter/material.dart';
import '../presenters/alarm_presenter.dart';
import 'package:intl/intl.dart';

class AlarmView extends StatefulWidget {
  const AlarmView({super.key});

  @override
  State<AlarmView> createState() => _AlarmViewState();
}

class _AlarmViewState extends State<AlarmView> {
  DateTime? _selectedDateTime;
  

  final AlarmPresenter _presenter = AlarmPresenter(); 

  Future<void> _pickDateTime() async {
    final date = await showDatePicker( //function to pick date and time for the alarm
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (date == null) return;

    final time = await showTimePicker( //function to pick time for the alarm
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (time == null) return;

    final dateTime = DateTime(//combine the selected date and time into a single DateTime object
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );

    setState(() {
      _selectedDateTime = dateTime;
    });
  }

  Future<void> _setAlarm() async { //function to set the alarm using the presenter, also shows a snackbar to confirm the alarm is set
    if (_selectedDateTime == null) return; 

    await _presenter.setAlarm(_selectedDateTime!);

  
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Alarm set')),
    );
  }

  Future<void> _cancelAlarm() async {
    await _presenter.cancelAlarm();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    appBar: AppBar(title: const Text('Set an Alarm')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _selectedDateTime == null //display alarm time if it's set, otherwise display "No alarm selected"
                  ? 'No alarm selected'
                  : 'Alarm: ${DateFormat('hh:mm a').format(_selectedDateTime!)}',
            ),
            const SizedBox(height: 20),  
            ElevatedButton(//button to pick date and time
              onPressed: _pickDateTime,
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                backgroundColor: Theme.of(context).colorScheme.primary,
                minimumSize: Size(100, 40)
              ),
              child: Text('Pick Date & Time', style: TextStyle(color: Theme.of(context).colorScheme.onPrimary)),
            ),
            const SizedBox(height: 10),
            ElevatedButton( //button to set the alarm
              onPressed: _setAlarm,
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                backgroundColor: Theme.of(context).colorScheme.primary,
                minimumSize: Size(100, 40)
              ),
              child: Text('Set Alarm', style: TextStyle(color: Theme.of(context).colorScheme.onPrimary)),
            ),
            const SizedBox(height: 10),
            ElevatedButton( //button to cancel the alarm or stop it if it's already ringing
              onPressed: _cancelAlarm,
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                backgroundColor: Theme.of(context).colorScheme.primary,
                minimumSize: Size(100, 40)
              ),
              child: Text('Stop Alarm', style: TextStyle(color: Theme.of(context).colorScheme.onPrimary)),
            ),
          ],
        ),
      ),
    );
  }
}
