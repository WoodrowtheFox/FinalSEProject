import 'package:finaleproject/views/home_screen.dart';
import 'package:finaleproject/views/profile_screen.dart';
import 'package:flutter/material.dart';
import '../presenters/auth_presenter.dart';
import 'signup_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../presenters/profile_presenter.dart';


class LoginScreen extends StatefulWidget{
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>{
  final _profilepresenter = ProfilePresenter();

  final GoogleSignIn _googleSignIn = GoogleSignIn(
  scopes: ['email'],
  );

  final _emailcontroller = TextEditingController();
  final _passwordcontroller = TextEditingController();
  final _presenter = AuthPresenter();

  String? _errorMessage;

  @override
  void dispose() {
    _emailcontroller.dispose();
    _passwordcontroller.dispose();
    super.dispose();
  }

  void _handleLogin() async {
    final error = await _presenter.login(
      _emailcontroller.text.trim(),
      _passwordcontroller.text.trim(),
    );
    if (!mounted) return;

    if(error != null) {
      setState(() => _errorMessage = error);
    } else {
      if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()), 
        );
    }}
  }

  _handleGuest() async {
    final error = await _presenter.login(
      "guestemail@gmail.com",
      "iamaguest",
    );
    if (!mounted) return;

    if(error != null) {
      setState(() => _errorMessage = error);
    } else {
      if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()), 
        );
    }}
  }

  Future<UserCredential?> signInWithGoogle() async {
  try {
    final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
    if (googleUser == null) return null; // user cancelled

    final GoogleSignInAuthentication googleAuth =
        await googleUser.authentication;

    final OAuthCredential credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    final UserCredential userCredential =
        await FirebaseAuth.instance.signInWithCredential(credential);
    
    return userCredential;

  } catch (e) {}
}

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text('Job Login'),
        automaticallyImplyLeading: false,
        ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            if(_errorMessage != null)
              Text(_errorMessage!, style: TextStyle(color: Theme.of(context).colorScheme.primary)),
            TextField(
              controller: _emailcontroller,
              decoration: const InputDecoration(labelText: 'Enter Email'),
            ),

            TextField(
              controller: _passwordcontroller,
              decoration: const InputDecoration(labelText: 'Password'),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(onPressed: _handleLogin, icon: Icon(Icons.upload, color: Theme.of(context).colorScheme.onPrimary), label: Text('Login with Email and Password', style: TextStyle(color: Theme.of(context).colorScheme.onPrimary)), style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                backgroundColor: Theme.of(context).colorScheme.primary,
                minimumSize: const Size.fromHeight(50),
              ),),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () async {
                UserCredential? user = await signInWithGoogle();
                if(user != null && mounted){
                  await _profilepresenter.addProfile(' ');
                  if(mounted){
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen()));
                  }
                }
              }, 
              icon: Icon(Icons.android_rounded, color: Theme.of(context).colorScheme.onPrimary),
              label: Text('Sign in with Google', style: TextStyle(color: Theme.of(context).colorScheme.onPrimary),),
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                backgroundColor: Theme.of(context).colorScheme.primary,
                minimumSize: const Size.fromHeight(50),
              ),
              ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () async {
                await _handleGuest();
                }, 
              icon: Icon(Icons.question_mark_outlined, color: Theme.of(context).colorScheme.onPrimary),
              label: Text('Sign in as a Guest', style: TextStyle(color: Theme.of(context).colorScheme.onPrimary)),
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                backgroundColor: Theme.of(context).colorScheme.primary,
                minimumSize: const Size.fromHeight(50),
              ),
              ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SignupScreen()),
                  );
              }, 
              icon: Icon(Icons.person, color: Theme.of(context).colorScheme.onPrimary), 
              label: Text('Dont have an Account? Sign Up', style: TextStyle(color: Theme.of(context).colorScheme.onPrimary)), 
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                backgroundColor: Theme.of(context).colorScheme.primary,
                minimumSize: const Size.fromHeight(50),
              ),),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () async {
                await FirebaseAuth.instance.sendPasswordResetEmail(email: _emailcontroller.text.trim());
              }, 
              icon: Icon(Icons.question_mark, color: Theme.of(context).colorScheme.onPrimary), 
              label: Text('Forgot Password? Send a Password Reset Email', style: TextStyle(color: Theme.of(context).colorScheme.onPrimary)), 
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                backgroundColor: Theme.of(context).colorScheme.primary,
                minimumSize: const Size.fromHeight(50),
              ),),
          ],
        ),
      ),
    );
  }
}