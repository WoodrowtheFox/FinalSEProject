import 'dart:async';
import 'package:finaleproject/models/career_goal.dart';
import 'package:finaleproject/presenters/career_presenter.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';

class GoalView extends StatefulWidget{
  const GoalView({super.key});

  @override
  State<GoalView> createState() => _Goal();
}

final GoalPresenter goalPresenter = GoalPresenter();

class _Goal extends State<GoalView> {

  bool _isLoading = true;

  final goalname = TextEditingController();
  final goaldescription = TextEditingController();

  String? name;
  String? description;
  bool shorttermgoal = false;
  bool iscomplete = false;
  String isshortterm = '';

  GoalModel? deleteid;

  @override
  void dispose() {
    super.dispose();
    goalname.dispose();
    goaldescription.dispose();
  }

  @override
  void initState() {
    super.initState();
    loadgoal();
  }

  Future<void> loadgoal() async {
    try {
      await goalPresenter.loadgoals();
    }
     catch (e) {} 
     finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void addgoal(){
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
        return AlertDialog(
          backgroundColor: Theme.of(context).colorScheme.surface,
          title: const Text('Add a Goal?'),
          content: SizedBox(
            height: 200,
            width: 100, 
            child: ListView(
            children: <Widget>[
              TextField(
                  controller: goalname,
                  autofocus:  true,
                  decoration: 
                  const InputDecoration(
                    hintText: 'Enter Goal Title',
                    contentPadding: EdgeInsets.symmetric(vertical: 20.0, horizontal: 10.0),
                  ),
                  onChanged: (value){
                    name = value;
                  }
                ),
                const SizedBox(height: 15),
              TextField(
                  controller: goaldescription,
                  autofocus:  true,
                  decoration: 
                  const InputDecoration(
                    hintText: 'Enter the Goal Description',
                    contentPadding: EdgeInsets.symmetric(vertical: 20.0, horizontal: 10.0),
                  ),
                  onChanged: (value){
                    description = value;
                  }
              ),
              const SizedBox(height: 15),
              Switch(
                value: shorttermgoal, 
                onChanged: (bool value) {
                  setDialogState(() => shorttermgoal = value);
                  }, 
                activeThumbColor: Theme.of(context).colorScheme.primary,),
              Center(child: Text('Is it a Long Term Goal')),
              const SizedBox(height: 15),
              TextButton(
              onPressed: () async{
                  await goalPresenter.addgoal(name ?? '', description ?? '', shorttermgoal);
                  await loadgoal();
                  setState((){});
                  Navigator.pop(context);
              },
              child: const Text('Add Your Goal'),
            ),
            TextButton(
              onPressed: () {Navigator.pop(context);},
              child: const Text('Cancel'),
            ),
            ],
        ),
        ));
      },
    );
  });
  }

  void removegoal() {
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
        return AlertDialog(
          title: const Text('Remove a Goal'),
          content: SizedBox(
            height: 300,
            width: 75, 
            child: ListView(
            children: <Widget>[
              SizedBox(
                height: 30,
                width: 75,
                child : DropdownButton<GoalModel>(
                hint: const Text(
                  'Which goal do you want to Remove?',
                  ),
                  isDense: true,
                  isExpanded: true,
                  value: deleteid,
                  onChanged: (value){
                    setDialogState(() {
                      deleteid = value;
                    });
                  },
                  items: [
                    const DropdownMenuItem<GoalModel>(
                      value: null,
                      child: Text('Please select the Goal Name'),
                    ),
                    ...goalPresenter.goal.map(
                      (name) => DropdownMenuItem(value: name, child: Text(name.goalname)),
                    ),
                  ],
                ),),
              TextButton(
              onPressed: () async{
                  await goalPresenter.deletegoal(deleteid ?? GoalModel(goalname: "", goaldescription: ""));
                  await loadgoal();
                  setState((){});
                  deleteid = null;
                  Navigator.pop(context);
              },
              child: const Text('Delete Goal'),
            ),
            TextButton(
              onPressed: () {Navigator.pop(context);},
              child: const Text('Cancel'),
            ),
            ],
          ),
        ),
        );
      },
    );
  });
  }

  handlecomplete(GoalModel goal) async {
    await goalPresenter.updatecomplete(goal, iscomplete);
    loadgoal();
  }

  viewgoal(GoalModel goal) {
    if(goal.shorttermgoal ==  true){
      isshortterm = 'Long Term Goal';
    }
    else{isshortterm = 'Short Term Goal';}
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
        return AlertDialog(
          title: Text('Goal: ' + goal.goalname),
          content: SizedBox(
            height: 300,
            width: 75, 
            child: ListView(
            children: <Widget>[
              Center(child: Text("Goal is a $isshortterm")),
              const SizedBox(height: 15),
              Center(child: Text("Description")),
              Center(child: Text(goal.goaldescription)),
              const SizedBox(height: 15),
              Center(child: Text("Is it Completed")),
              Switch(
                value: goal.iscomplete, 
                onChanged: (bool value) {setDialogState(() {
                goal.iscomplete = value;
                handlecomplete(goal);
                });}, 
                activeThumbColor: Theme.of(context).colorScheme.primary,
                ),
            TextButton(
              onPressed: () {
                iscomplete = false;
                Navigator.pop(context);},
              child: const Text('Close'),
            ),
            ],
          ),
        ),
        );
      },
    );
  });
  }
  @override
  Widget build(BuildContext context){
    final goals = goalPresenter.goal;
    return Scaffold(
      appBar: AppBar(title: const Text('Goals'),
      actions: [
        IconButton(
          icon: const Icon(
            Icons.delete
          ),
          onPressed: () => removegoal(),
          ),
          ],
        ),
      body: 
        _isLoading
        ? const Center(child: CircularProgressIndicator())
        : ListView.separated(
        separatorBuilder: (context, index) => const SizedBox(height: 10),
        itemCount: goals.length,
        itemBuilder: (context, index){
          return SizedBox(
            height: 50,
            child: ListView(
              children: [
                ElevatedButton(
                onPressed: () => viewgoal(goals[index]), 
                child: 
                Text(
                  "View: " + goals[index].goalname, 
                  style: TextStyle(
                    decoration: goals[index].iscomplete ? TextDecoration.lineThrough : TextDecoration.none,
                    decorationColor: Colors.black,
                    decorationThickness: 5.0
                  ))),
                ],
              ),
          );        
        },
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'career_goal',
        onPressed: () => addgoal(),
        backgroundColor: Theme.of(context).colorScheme.primary,
        child: Icon(Icons.add),
      ),
    );
  }
}