import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static final StorageService _instance  = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  late SharedPreferences _prefs;

  Future<void> init() async{
    _prefs = await SharedPreferences.getInstance();
  }


  String _timeOfDayToString(TimeOfDay time) {
    return '${time.hour}:${time.minute}';
  }
  
  TimeOfDay _stringToTimeOfDay(String timeString) {
    final parts = timeString.split(':');
    return TimeOfDay(
      hour: int.parse(parts[0]),
      minute: int.parse(parts[1]),
    );
  }

  Future<void> saveTodoList(List todoList) async {
    List<Map<String, dynamic>> storableList = [];
    
    for (var item in todoList) {
      storableList.add({
        'task': item[0],
        'time': _timeOfDayToString(item[1]),
        'completed': item[2],
      });
    }
    
    final jsonString = json.encode(storableList);
    await _prefs.setString('todo_list', jsonString);
  }


  List loadTask(){
    final jsonString = _prefs.getString("todo_list");
    if(jsonString == null) return [];
    final List<dynamic> parsedList = json.decode(jsonString);
    List result = [];
    for(var item in parsedList){
      result.add([
        item["task"],
        _stringToTimeOfDay(item['time']),
        item['completed'],
      ]);
    }
    return result;
  }


  Future<void> saveReward(int reward) async {
    await _prefs.setInt('total_reward', reward);
  }

  int loadReward() {
    return _prefs.getInt('total_reward') ?? 0;
  }
}