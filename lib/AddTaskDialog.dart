import 'package:flutter/material.dart';

class AddTaskDialog extends StatefulWidget {
  AddTaskDialog({super.key, required this.addFunction});

  final Function(String, TimeOfDay) addFunction;

  @override
  State<AddTaskDialog> createState() => _AddTaskDialogState();
}

class _AddTaskDialogState extends State<AddTaskDialog> {
  final _taskController = TextEditingController(); 
  
  int _selectedHour = 0;

  int _selectedMinute = 0;

  void _addTaskWithTime(){
    final time = TimeOfDay(hour: _selectedHour, minute: _selectedMinute);
    widget.addFunction(_taskController.text,time);
    _taskController.clear();
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
            title:Text('Add a new task'),
            backgroundColor: Colors.white,
            constraints: BoxConstraints(
              minWidth: 600,
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: _taskController,
                  decoration: InputDecoration(
                    filled:false,
                    fillColor: Colors.white,
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.black,
                      ),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.black,
                      ),
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
                SizedBox(height: 40),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          Text('Hours', style: TextStyle(fontSize: 16)),
                          DropdownButton<int>(
                            value: _selectedHour,
                            isExpanded: true,
                            items: List.generate(99, (index){
                              return DropdownMenuItem(
                                value: index,
                                child: Text(index.toString().padLeft(2,'0')),
                                );
                            }), 
                            onChanged: (value){
                              setState(() {
                                _selectedHour = value!;
                              });
                            }
                            )
                        ],
                    )),
                    SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        children: [
                          Text('Minutes', style: TextStyle(fontSize: 16)),
                          DropdownButton<int>(
                            value: _selectedMinute,
                            isExpanded: true,
                            items: List.generate(60, (index){
                              return DropdownMenuItem(
                                value: index,
                                child: Text(index.toString().padLeft(2,'0')),
                                );
                            }), 
                            onChanged: (value){
                              setState(() {
                                _selectedMinute = value!;
                              });
                            }
                            )
                        ],
                    )),
                    
                  ],
                ),


              ],
            ), 
            actions: [
              TextButton(
                onPressed:(){
                Navigator.of(context).pop();
                _taskController.clear();
                },
                child: const Icon(Icons.dangerous_outlined)
                ),
                ElevatedButton(
                  onPressed: _addTaskWithTime, 
                  child: const Icon(Icons.task_alt_rounded))
            ],
        );
  }
}