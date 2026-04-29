import 'package:flutter/material.dart';


class HomeScreen extends StatefulWidget{
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => MainScreen();
}

class MainScreen extends State<HomeScreen>{
  
  @override
  void initState() {
    super.initState();
  }

  //index for the stack that controls screen switching
  int _selectedIndex = 0;
  
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Job App!!'),
      ),
      //Put your screens in here, and the button should link to the index of the screen in the list 
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          _buildHomeScreen()
        ],
      )
    );
  }

  void _onNavButtonTapped(int index){
      setState(() {
        if (_selectedIndex == index && index == 1) {
        }
        _selectedIndex = index;
      });
  }
  //This is what will build the homescreen so that it can be used in the indexed stack
  Widget _buildHomeScreen(){
    return Padding(
      padding: const EdgeInsets.all(20),
      child: ListView(
        children: [
          FloatingActionButton(
            onPressed: () => _onNavButtonTapped(0),
            backgroundColor: Theme.of(context).colorScheme.primary,
            child: Text('Green Button')
            )
        ],
      ),
    );
  }
}