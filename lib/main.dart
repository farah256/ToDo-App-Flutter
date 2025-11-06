import 'package:flutter/material.dart';
import 'package:todo_app/AddTaskDialog.dart';
import 'package:todo_app/playTimeDialog.dart';
import 'package:todo_app/storage_service.dart';
import 'package:todo_app/todo_list.dart';
void main(List<String> args) {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TODO App',
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final StorageService _storage = StorageService();
  List toDolist = [];
  int _totalReward = 0;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    await _storage.init();
    setState(() {
      toDolist = _storage.loadTask();
      _totalReward = _storage.loadReward();
    });
  }
  Future<void> _saveData() async {
    await _storage.saveTodoList(toDolist);
    await _storage.saveReward(_totalReward);
  }

  void changeCheckBox(int index){
    setState(() {
      bool wasUnchecked = !toDolist[index][2];
      toDolist[index][2] = !toDolist[index][2];
      if(wasUnchecked && toDolist[index][2]){
        _addReward(5);
      }
     
    });
     _saveData();
  }
  void addNewTask(String taskName,TimeOfDay _selectedTime){
    setState(() {
      toDolist.add([taskName,_selectedTime,false]);
    
    });
     _saveData();
  }
  void deleteTask(int index){
    setState(() {
      toDolist.removeAt(index);
    });
     _saveData();
  }
  void _addReward(int reward) {
    setState(() {
      _totalReward += reward;
    });
     _saveData();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(255, 255, 255, 1),
      appBar: AppBar(
        title: const Text('ToDo'),
        backgroundColor: Color.fromRGBO(227, 191, 245, 1),
      ),
      body:Column(
        children: [
          Padding(padding: EdgeInsets.symmetric(vertical: 20)),
          Row(children: [
           Padding(padding: EdgeInsets.symmetric(horizontal: 20)),
            Text("Reward: ",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: const Color.fromARGB(136, 89, 11, 31)
          ),
          ),
          SizedBox(width: 10),
          Text("$_totalReward",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
          ),
          SizedBox(width: 10),
          Icon(Icons.star_border_sharp,
          size: 33,),
          ],),
          
          Expanded(
            child: ListView.builder(
                    itemCount: toDolist.length,
                    itemBuilder: (BuildContext context, index){
              return ToDoList(
                task: toDolist[index][0],
                check: toDolist[index][2],
                selectedTime: toDolist[index][1],
                onChanged: (value) => changeCheckBox(index),
                deleteTask: (context) => deleteTask(index), 
                playTime: (context) => _playTime(index),
              );
                    }
                    ),
          ),
        ],
      ),
        floatingActionButton: 
               FloatingActionButton(
                onPressed: _addNewTask,
                child: const Icon(Icons.add_task_sharp),
              ),
            
        
       
    );
  }
  void _addNewTask (){
    showDialog(
      context: context, 
      builder: (BuildContext context){
        return AddTaskDialog(
          addFunction: addNewTask,

        );
      });
  }
  void _playTime(int index) { 
  showDialog(
    context: context, 
    builder: (BuildContext context) {
      return PlayTimeDialog( 
        duration: toDolist[index][1],
        onTimerComplete: () {
          setState(() {
            toDolist[index][2] = true; 
            _addReward(_calculateReward(toDolist[index][1])); 
          });
        },
      );
    }
  );
  changeCheckBox(index);
}
int _calculateReward(TimeOfDay duration) {
  if (duration.hour >= 5) {
    return 50;
  } else if (duration.hour >= 2) {
    return 30;
  } else if (duration.hour >= 1) {
    return 20;
  } else if (duration.minute > 0) {
    return 10;
  } 
  return 0;
}
}