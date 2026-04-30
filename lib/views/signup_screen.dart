import 'package:finaleproject/views/profile_screen.dart';
import 'package:flutter/material.dart';
import '../presenters/auth_presenter.dart';
import 'login_screen.dart';
import '../presenters/profile_presenter.dart';
import 'package:flutter_dropdown_alert/alert_controller.dart';
import 'package:flutter_dropdown_alert/model/data_alert.dart';

class SignupScreen extends StatefulWidget{
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _emailcontroller = TextEditingController();
  final _passwordcontroller = TextEditingController();
  final _confirmPasswordcontroller = TextEditingController();
  final _presenter = AuthPresenter();
  final _profilepresenter = ProfilePresenter();

  String? _errorMessage;

  void _handleSignup() async {
    final password = _passwordcontroller.text.trim();
    final confirmPassword = _confirmPasswordcontroller.text.trim();

    if (password != confirmPassword){
      setState(() => _errorMessage = "Passwords do not match.");
      return;
    }
    final error = await _presenter.signUp(
      _emailcontroller.text.trim(), password,);
    if (error != null) {
      setState(() => _errorMessage = error);
    } else{
      await _profilepresenter.addProfile(' ', );
      AlertController.show("Points Notification", "You got 50 points!", TypeAlert.success);
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => ProfileScreen()));
    }
  }
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sleep Sign Up'),
        automaticallyImplyLeading: false
    ),
    body: Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          if(_errorMessage != null)
            Text(_errorMessage!, style: TextStyle(color: Theme.of(context).colorScheme.primary)),
          TextField(
            controller: _emailcontroller,
            decoration: const InputDecoration(labelText: 'Enter your Email'),
          ),
          TextField(
            controller: _passwordcontroller,
            obscureText: true,
            decoration: const InputDecoration(labelText: 'Enter your Password'),
          ),
          TextField(
            controller: _confirmPasswordcontroller,
            obscureText: true,
            decoration: const InputDecoration(labelText: 'Confirm your Password'),
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
              onPressed: () {_handleSignup();},
              icon: const Icon(Icons.arrow_circle_down), 
              label: const Text('Sign Up with Email and Password'), 
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                minimumSize: const Size.fromHeight(50),
              ),),
          const SizedBox(height: 20),
          ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
            );
              },
              icon: const Icon(Icons.arrow_back), 
              label: const Text('Already have a Sleep Account? Log in'), 
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                minimumSize: const Size.fromHeight(50),
              ),),
        ],  
      ),
      ),
    );
  }
}