import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:mustafa_api/models/task.dart';
import 'package:mustafa_api/models/taskListing.dart';

class TaskService{
  String baseUrl = "https://todo-nu-plum-19.vercel.app/";
  ///Create Task
  Future<TaskModel> createTask({
    required String token,
    required String description,
  })async{
    try{
      http.Response res = await http.post(
        Uri.parse('$baseUrl/todos/add'),
        headers: {'Authorization':  token,'Content-Type': 'application/json'},
        body: jsonEncode({
          'description': description,
        }),
      );
      if(res.statusCode == 200 || res.statusCode == 201){
        return TaskModel.fromJson(jsonDecode(res.body));
      }
      else{
        throw Exception('Failed to update user');
      }

    }catch(e){
      throw Exception(e.toString());
    }
  }
  ///Get All Task
  Future<TaskListingModel> getAllTask({
    required String token,
  })async{
    try{
      http.Response res = await http.get(
        Uri.parse('$baseUrl/todos/get'),
        headers: {'Authorization':  token,},
      );
      if(res.statusCode == 200 || res.statusCode == 201){
        return TaskListingModel.fromJson(jsonDecode(res.body));
      }
      else{
        throw Exception('Failed to update user');
      }

    }catch(e){
      throw Exception(e.toString());
    }
  }
  ///Get Completed Task
  ///Get InCompleted Task
  ///Update Task
  ///Delete Task
  ///Mark As Complete Task
  ///Filter Task
  Future<TaskListingModel> filterTask({
    required String token,
    required String startDate,
    required String endDate,
  })async{
    try{
      http.Response res = await http.get(
        Uri.parse('$baseUrl/todos/filter?startDate=$startDate&endDate=$endDate'),
        headers: {'Authorization':  token,},
      );
      if(res.statusCode == 200 || res.statusCode == 201){
        return TaskListingModel.fromJson(jsonDecode(res.body));
      }
      else{
        throw Exception('Failed to update user');
      }

    }catch(e){
      throw Exception(e.toString());
    }
  }
  ///Search Task
  Future<TaskListingModel> searchTask({
    required String token,
    required String keyword,
  })async{
    try{
      http.Response res = await http.get(
        Uri.parse('$baseUrl/todos/search?keywords=$keyword'),
        headers: {'Authorization':  token,},
      );
      if(res.statusCode == 200 || res.statusCode == 201){
        return TaskListingModel.fromJson(jsonDecode(res.body));
      }
      else{
        throw Exception('Failed to update user');
      }

    }catch(e){
      throw Exception(e.toString());
    }
  }
}