import 'package:finaleproject/views/profile_screen.dart';
import 'package:finaleproject/views/sound_view.dart';
import 'package:finaleproject/views/video_view.dart';
import 'package:finaleproject/views/software_salaries_list_view.dart';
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
        title: _selectedIndex == 0 ? 
          Text('Home', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),) : 
          Text('Dif. Screen '),
        leading: IconButton(
          icon: Icon(Icons.settings),
          onPressed: () => _onNavButtonTapped(1)
        ),
        //homescreen button on the right
        actions: [
          IconButton(
            icon: Icon(Icons.home),
            onPressed: () => _onNavButtonTapped(0)
          )
        ]
      ),


      //Put your screens in here, and the button should link to the index of the screen in the list 
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          _buildHomeScreen(),
          ProfileScreen(),
          SoundView(),
          VideoView(),
          SoftwareJobsListView(),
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
    return Column(
      children: [
        Row(         
          spacing: 25, 
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 315,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children:[
                  Ink(
                    height: 150,
                    width: 150,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/graph.png'),
                        fit: BoxFit.cover,
                        )
                    ),
                    child: InkWell(
                      onTap: () {},
                      child: Center(
                        child: Text('Hi')
                      )
                    )
                  ),
                  Text("secondary button here")
                ]
              )
            ),
            SizedBox(height: 315, child: VerticalDivider(color: Theme.of(context).colorScheme.primary, width: 0, thickness: 2,)),
            SizedBox(
              height: 315,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children:[
                  Text("main button will be here"),
                  Text("secondary button here")
                ]
              )
            ),
          ]
        ),
        Divider(color: Theme.of(context).colorScheme.primary, height: 0, thickness: 2),
        SizedBox(height: 25),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 25),
          child: ElevatedButton.icon(
            onPressed: () => _onNavButtonTapped(3), 
            icon: Icon(Icons.play_arrow, color: Theme.of(context).colorScheme.onPrimary, size: 20),
            label: Text('Videos', style: TextStyle(fontSize: 20, color: Theme.of(context).colorScheme.onPrimary)),
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
              backgroundColor: Theme.of(context).colorScheme.primary,
              minimumSize: Size(double.infinity, 50)
            )
          )
        ),
        SizedBox(height: 25),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 25),
          child: ElevatedButton.icon(
            onPressed: () => _onNavButtonTapped(2), 
            icon: Icon(Icons.music_note, color: Theme.of(context).colorScheme.onPrimary, size: 20),
            label: Text('Prep-Music', style: TextStyle(fontSize: 20, color: Theme.of(context).colorScheme.onPrimary)),
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
              backgroundColor: Theme.of(context).colorScheme.primary,
              minimumSize: Size(double.infinity, 50)
            )
          )
        ),
        SizedBox(height: 25),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 25),
          child: ElevatedButton.icon(
            onPressed: () => _onNavButtonTapped(0), 
            icon: Icon(Icons.book, color: Theme.of(context).colorScheme.onPrimary, size: 20),
            label: Text('Career Goals', style: TextStyle(fontSize: 20, color: Theme.of(context).colorScheme.onPrimary)),
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
              backgroundColor: Theme.of(context).colorScheme.primary,
              minimumSize: Size(double.infinity, 50)
            )
          )
        ),
      ],
    );
  }

}