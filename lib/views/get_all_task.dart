import 'package:flutter/material.dart';
import 'package:mustafa_api/models/taskListing.dart';
import 'package:mustafa_api/services/task.dart';
import 'package:mustafa_api/views/create_task.dart';
import 'package:mustafa_api/views/filter_task.dart';
import 'package:mustafa_api/views/get_completed_task.dart';
import 'package:mustafa_api/views/get_incompleted_task.dart';
import 'package:mustafa_api/views/get_profile.dart';
import 'package:mustafa_api/views/search_task.dart';
import 'package:mustafa_api/views/update_task.dart';
import 'package:provider/provider.dart';

import '../provider/provider.dart';

class GetAllTask extends StatefulWidget {
  const GetAllTask({super.key});

  @override
  State<GetAllTask> createState() => _GetAllTaskState();
}

class _GetAllTaskState extends State<GetAllTask> {
  @override
  Widget build(BuildContext context) {
    var userProvider = Provider.of<UserTokenProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Get All Task"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=> GetCompletedTask()));
          }, icon: Icon(Icons.circle)),
          IconButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=> GetInCompletedTask()));
          }, icon: Icon(Icons.incomplete_circle)),
          IconButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=> SearchTask()));
          }, icon: Icon(Icons.search)),
          IconButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=> FilterTask()));
          }, icon: Icon(Icons.filter)),
          IconButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=> GetProfile()));
          }, icon: Icon(Icons.person)),
        ],
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=> CreateTask()));
      },child: Icon(Icons.add),),
      body: FutureProvider.value(
          value: TaskServices().getAllTask(userProvider.getToken().toString()),
          initialData: TaskListingModel(),
          builder: (context, child){
            TaskListingModel taskListingModel = context.watch<TaskListingModel>();
            return ListView.builder(
              itemCount: taskListingModel.tasks!.length,
              itemBuilder: (BuildContext context, int index) {
              return ListTile(
                leading: Icon(Icons.task),
                title: Text(taskListingModel.tasks![index].description.toString()),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(onPressed: ()async{
                      try{
                        await TaskServices().deleteTask(
                            token: userProvider.getToken().toString(),
                            taskID: taskListingModel.tasks![index].id.toString())
                            .then((value){
                              showDialog(context: context, builder: (BuildContext context) {
                                return AlertDialog(
                                  content: Text("Task Deleted Successfully"),
                                  actions: [
                                    TextButton(onPressed: (){
                                      Navigator.pop(context);
                                      Navigator.pop(context);
                                    }, child: Text("Okay"))
                                  ],
                                );
                              },);
                        });
                      }catch(e){
                        ScaffoldMessenger.of(context)
                            .showSnackBar(SnackBar(content: Text("Task Deleted Successfully")));
                      }
                    }, icon: Icon(Icons.delete)),
                    IconButton(onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>UpdateTask(model: taskListingModel.tasks![index])));
                    }, icon: Icon(Icons.edit)),
                    Checkbox(
                        value: taskListingModel.tasks![index].complete ?? false,
                        onChanged: taskListingModel.tasks![index].complete == true ? null
                        : (value)async{
                          try{
                            await TaskServices().markTaskAsCompleted(
                                token: userProvider.getToken().toString(),
                                taskID: taskListingModel.tasks![index].id.toString());
                          }catch(e){
                            ScaffoldMessenger.of(context)
                                .showSnackBar(SnackBar(content: Text(e.toString())));
                          }
                        })
                  ],
                ),
              );
            },);
          },
      ),
    );
  }
}
