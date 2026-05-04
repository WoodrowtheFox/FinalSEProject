import 'package:finaleproject/views/ai_career_view.dart';
import 'package:finaleproject/views/career_view.dart';
import 'package:finaleproject/views/profile_screen.dart';
import 'package:finaleproject/views/sound_view.dart';
import 'package:finaleproject/views/video_view.dart';
import 'package:finaleproject/views/software_salaries_list_view.dart';
import 'package:flutter/material.dart';
import 'package:finaleproject/views/alarm_view.dart';

class HomeScreen extends StatefulWidget{
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => MainScreen();
}

class MainScreen extends State<HomeScreen>{
  
  String _getScreenName (int screen) {
    return ["Home","Settings","Audios","Videos","Software Engineering", "Career Goals", "AI Jobs", "Alarm"] [screen];
  }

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
        backgroundColor: Theme.of(context).colorScheme.secondary,
        centerTitle: true,
        title: Text(_getScreenName(_selectedIndex), style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),),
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
          GoalView(),
          JobSearchScreen(),
          AlarmView(),
        ],
      )
    );
  }

  //Navigation button logic
  void _onNavButtonTapped(int index){
      setState(() {
        if (_selectedIndex == index && index == 1) {
        }
        _selectedIndex = index;
      });
  }

  //shows intellectual property stuff
  void _onIPButtonTapped(){
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Theme.of(context).colorScheme.surface,
          title: Text('IP information'),
          content: Text('- Software jobs dataset: Software Engineering Jobs & Salaries 2024 - Emre Öksüz\n' + 
                        '- AI job info dataset: 🤖 AI Job Impact & Salary Dataset (2015–2035) - Shreyash Gade\n' +
                        '- All Images used are free-to-use stock images.',
                        textAlign: TextAlign.center,
          )
        );
      }
    );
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
              child: Expanded(
                child: Column(
                  spacing: 25,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children:[
                    Text("Software\nEngineering", textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17
                    )),
                    Ink(
                      height: 150,
                      width: 150,
                      decoration: BoxDecoration(
                        border: Border.all(color: Theme.of(context).colorScheme.primary),
                        borderRadius: BorderRadius.circular(5),
                        image: DecorationImage(
                          image: AssetImage('assets/Software.png'),
                          fit: BoxFit.cover,
                          )
                        ),
                        child: InkWell(
                          onTap: () => _onNavButtonTapped(4),
                          child: Stack(
                            children: [
                              Positioned(
                                bottom: 0,
                                left: 0,
                                right: 0,
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Theme.of(context).colorScheme.primary.withValues(alpha: .67),
                                    borderRadius: BorderRadius.only(bottomLeft: Radius.circular(4), bottomRight: Radius.circular(4))
                                  ),
                                  child: Text("See Jobs", textAlign: TextAlign.center, style: TextStyle(color: Theme.of(context).colorScheme.onPrimary))
                                )
                              )
                            ]
                          )
                        )
                      ),
                    ElevatedButton.icon(
                      onPressed: () {},
                      icon: Icon(Icons.bookmark, color: Theme.of(context).colorScheme.onPrimary),
                      label: Text("Saved Jobs", style: TextStyle(color: Theme.of(context).colorScheme.onPrimary, fontSize: 15)),
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        minimumSize: Size(150, 25)
                      )
                    )
                  ]
                )
              )  
            ),
            SizedBox(height: 315, child: VerticalDivider(color: Theme.of(context).colorScheme.primary, width: 0, thickness: 2,)),
            SizedBox(
              height: 315,
              child: Expanded(
                child: Column(
                  spacing: 25,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children:[
                    Text("AI\n", textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17
                    )),
                    Ink(
                      height: 150,
                      width: 150,
                      decoration: BoxDecoration(
                        border: Border.all(color: Theme.of(context).colorScheme.primary),
                        borderRadius: BorderRadius.circular(5),
                        image: DecorationImage(
                          image: AssetImage('assets/AI.png'),
                          fit: BoxFit.cover,
                          )
                        ),
                        child: InkWell(
                          onTap: () => _onNavButtonTapped(6),
                          child: Stack(
                            children: [
                              Positioned(
                                bottom: 0,
                                left: 0,
                                right: 0,
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Theme.of(context).colorScheme.primary.withValues(alpha: .67),
                                    borderRadius: BorderRadius.only(bottomLeft: Radius.circular(4), bottomRight: Radius.circular(4))
                                  ),
                                  child: Text("See Jobs", textAlign: TextAlign.center, style: TextStyle(color: Theme.of(context).colorScheme.onPrimary))
                                )
                              )
                            ]
                          )
                        )
                      ),
                    ElevatedButton.icon(
                      onPressed: () {},
                      icon: Icon(Icons.bookmark, color: Theme.of(context).colorScheme.onPrimary),
                      label: Text("Saved Jobs", style: TextStyle(color: Theme.of(context).colorScheme.onPrimary, fontSize: 15)),
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        minimumSize: Size(150, 25)
                      )
                    )
                  ]
                )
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
            onPressed: () => _onNavButtonTapped(5), 
            icon: Icon(Icons.book, color: Theme.of(context).colorScheme.onPrimary, size: 20),
            label: Text('Career Goals', style: TextStyle(fontSize: 20, color: Theme.of(context).colorScheme.onPrimary)),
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
            onPressed: () => _onNavButtonTapped(7),
            icon: Icon(Icons.alarm, color: Theme.of(context).colorScheme.onPrimary, size: 20),
            label: Text('Alarm', style: TextStyle(fontSize: 20, color: Theme.of(context).colorScheme.onPrimary)),
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
              backgroundColor: Theme.of(context).colorScheme.primary,
              minimumSize: Size(double.infinity, 50)
            )
          )
        ),
        SizedBox(height: 100),
        TextButton(
          child: Text("Intellectual Property Information", textAlign: TextAlign.center , style: TextStyle(color: Colors.grey, fontStyle: FontStyle.italic)),
          onPressed: () => _onIPButtonTapped(),
        )
      ],
    );
  }

}