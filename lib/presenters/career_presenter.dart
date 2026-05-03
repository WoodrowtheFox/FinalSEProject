
import 'package:finaleproject/models/career_goal.dart';

class GoalPresenter {

  final List<GoalModel> _goals = [];

  List<GoalModel> get goal => _goals;

  Future<void> loadgoals() async {
    final goals = await GoalModel.loadgoals();
    _goals
    ..clear()
    ..addAll(goals);
  }

  Future<void> addgoal(String goalname, String goaldescription, bool shortterm) async {
    _goals.add(GoalModel(goalname: goalname, goaldescription: goaldescription, shorttermgoal: shortterm));
    await GoalModel.addgoal(goalname, goaldescription, shortterm);
  }

  Future<void> deletegoal(GoalModel goal) async {
    _goals.removeWhere((item) => item.goalname == goal.goalname);
    await GoalModel.removegoal(goal.goalname);
  }

  Future<void> updatecomplete(GoalModel goal, bool iscomplete) async {
    _goals.firstWhere((item) => item.goalname == goal.goalname).iscomplete = iscomplete;
    await GoalModel.updatecomplete(goal, goal.goalname, iscomplete);
  }

  Future<void> updateshortterm(GoalModel goal, bool shorttermgoal) async {
    _goals.firstWhere((item) => item.goalname == goal.goalname).shorttermgoal = shorttermgoal;
    await GoalModel.updateshortterm(goal, goal.goalname, shorttermgoal);
  }
}