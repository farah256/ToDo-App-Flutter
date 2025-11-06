import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class ToDoList extends StatelessWidget {
  const ToDoList({super.key, required this.task, required  this.check, required this.onChanged, required this.deleteTask, required this.selectedTime, required this.playTime});
  final String task;
  final bool check;
  final Function(bool? value)? onChanged;
  final Function(BuildContext)? deleteTask;
  final TimeOfDay selectedTime;
  final Function(BuildContext)? playTime;

  String _formatTime(TimeOfDay time){
    final hour = time.hour;
    final minute = time.minute;
    return '$hour:$minute';
  }
  @override
  Widget build(BuildContext context) {
    return Padding(
              padding: const EdgeInsets.only(
                left: 10,
                right: 10,
                top: 10,
                bottom: 0,
              ),
              child: Slidable(
                endActionPane: ActionPane(
                  motion: StretchMotion(),
                  children: [SlidableAction(
                    onPressed: deleteTask,
                    icon:  Icons.delete_sweep_outlined,
                    backgroundColor: Colors.redAccent,
                    borderRadius: BorderRadius.circular(20),
                    flex: 2,
                    ),]
                    
                    ),
                    startActionPane: ActionPane(
                  motion: StretchMotion(),
                  children: [SlidableAction(
                    onPressed: playTime,
                    icon: Icons.play_circle_outlined,
                    backgroundColor: const Color.fromARGB(255, 82, 148, 255),
                    borderRadius: BorderRadius.circular(20),
                    flex: 2,
                    ),]
                    
                    ),
                child: Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.purple[100],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children:[
                      Checkbox(
                        value: check, 
                        onChanged: onChanged,
                        checkColor: Colors.white,
                        activeColor: Colors.black,
                        side:const BorderSide(
                          color: Colors.black,
                        )
                      ),
                       Text(
                    task,
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.black,
                      decoration: 
                      check? 
                      TextDecoration.lineThrough : 
                      TextDecoration.none,
                      decorationThickness: 2,
                      decorationColor: Colors.white,
                    ),
                  ),
                  
                    ] 
                  )
                
                ),
              ),
              );
  }
}