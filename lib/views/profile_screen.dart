import 'package:flutter/material.dart';
import '../presenters/auth_presenter.dart';
import '../presenters/profile_presenter.dart';
import 'login_screen.dart';
import 'package:flutter/src/painting/image_provider.dart';
import 'package:finaleproject/models/notification_model.dart';

final AuthPresenter _presenter = AuthPresenter();
final ProfilePresenter _profilePresenter = ProfilePresenter();

void _logout(BuildContext context) async {
  await _presenter.logout();
  Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(builder: (_) => const LoginScreen()),
    (_) => false,
  );
}

class ProfileScreen extends StatefulWidget{
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>{

  final name = TextEditingController();
  final url_cont = TextEditingController();

  bool _isLoading = true;

  int temp = 0;
  String name_var = '';
  String url = '';

  bool Notification = false;
  bool isDark = false;

  @override
  void initState(){
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    try {
      await _profilePresenter.loadProfile();
    } finally {
      if (mounted) {
        setState(() {
            url = _profilePresenter.profile.url;
            _isLoading = false;
            name_var = _profilePresenter.profile.name;
            name.text = name_var;
            Notification = _profilePresenter.profile.Notification;
        });
      }
    }
  }

  void updatename(){
    name.clear();
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text('Change name?'),
            content: TextField(
              controller: name,
              decoration: const InputDecoration(
                labelText: 'What is your name?',
              ),
            ),
            actions: [
              TextButton(
                onPressed: () async {
                  await _profilePresenter.updatename(name.text.trim());
                  Navigator.of(context).pop();
                  setState(() {
                    name_var = name.text.trim();
                  });
                },
                child: Text('Update'),
              ),
              TextButton (
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text('Close')
              )
            ]
          );
        }      
      );
  }

  void updateprofilepicture(){
    url_cont.clear();
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text('Update Profile Picture'),
            content: TextField(
              controller: url_cont,
              decoration: const InputDecoration(
                labelText: 'Use copy image address or copy image link for your image',
              ),
            ),
            actions: [
              TextButton(
                onPressed: () async {
                  await _profilePresenter.updateimage(url_cont.text.trim());
                  Navigator.of(context).pop();
                  setState(() {
                    url = url_cont.text.trim();
                  });
                },
                child: Text('Update'),
              ),
              TextButton (
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text('Close')
              )
            ]
          );
        }      
      );
  }
  void handlenotifications(bool value) async {
    await _profilePresenter.togglenotification(value);
    NotificationModel.setNotificationsEnabled(value);
  }
  void handlelightmode(bool value) async{
    await _profilePresenter.togglelightmode(value);
  }
  @override
  Widget build(BuildContext context){
    final email = _presenter.getCurrentUserEmail() ?? 'Unknown User';

    return Scaffold(
      appBar: AppBar(
        title: Text('Hello, $name_var',
          style: TextStyle(
          fontSize: 24.0, 
          fontWeight: FontWeight.bold,)
        ),
        automaticallyImplyLeading: false,
    ),
    body: Padding(
      padding: const EdgeInsets.all(24.0),
      child: ListView(
        children: [
        CircleAvatar(
            backgroundImage: NetworkImage(url),
            radius: 50,
            backgroundColor: Theme.of(context).colorScheme.primary,
          ),
        Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12)
          ),
          child: ListTile(
            leading: const Icon(Icons.email),
            title: const Text('Email'),
            subtitle: Text(email),
          ),
          ),
        const SizedBox(height: 15),
        ElevatedButton.icon(
            onPressed: () => updateprofilepicture(),
            icon: Icon(Icons.picture_in_picture, color: Theme.of(context).colorScheme.onPrimary),
            label: Text('Change Profile Picture', style: TextStyle(color: Theme.of(context).colorScheme.onPrimary)),
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
              minimumSize: const Size.fromHeight(50),
              foregroundColor: Colors.black,
              backgroundColor: Theme.of(context).colorScheme.primary,
              ),
            ),
        const SizedBox(height: 15),
          ElevatedButton.icon(
            onPressed: () => updatename(),
            icon: Icon(Icons.edit_attributes, color: Theme.of(context).colorScheme.onPrimary),
            label: Text('Your name: $name_var', style: TextStyle(color: Theme.of(context).colorScheme.onPrimary)),
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
              minimumSize: const Size.fromHeight(50),
              foregroundColor: Colors.black,
              backgroundColor: Theme.of(context).colorScheme.primary,
              ),
            ),
          const SizedBox(height: 15),
          Switch(
            value: Notification, 
            onChanged: (bool value) {setState(() {
              Notification = value;
              handlenotifications(Notification);
            });}, 
            activeThumbColor: Theme.of(context).colorScheme.primary,),
          Center(child: Text('Enable Notifications')),
          const SizedBox(height: 15),
          Switch(
            value: isDark, 
            onChanged: (bool value) {setState(() {
              isDark = value;
              handlelightmode(isDark);
            });}, 
            activeThumbColor: Theme.of(context).colorScheme.primary,),
          Center(child: Text('Enable Dark Mode')),
          const SizedBox(height: 15),
          ElevatedButton.icon(
            onPressed: () => _logout(context),
            icon: Icon(Icons.logout, color: Theme.of(context).colorScheme.onPrimary),
            label: Text('Logout', style: TextStyle(color: Theme.of(context).colorScheme.onPrimary),),
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
              minimumSize: const Size.fromHeight(50),
              foregroundColor: Colors.black,
              backgroundColor: Theme.of(context).colorScheme.primary,
              ),
            ),
        ],
      ),
    ),
    );
  }
}