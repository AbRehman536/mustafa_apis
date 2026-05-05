import 'package:flutter/material.dart';
import 'package:mustafa_api/models/taskListing.dart';
import 'package:mustafa_api/services/task.dart';
import 'package:mustafa_api/views/create_task.dart';
import 'package:mustafa_api/views/update_task.dart';
import 'package:provider/provider.dart';

import '../provider/provider.dart';

class GetInCompletedTask extends StatefulWidget {
  const GetInCompletedTask({super.key});

  @override
  State<GetInCompletedTask> createState() => _GetInCompletedTaskState();
}

class _GetInCompletedTaskState extends State<GetInCompletedTask> {
  @override
  Widget build(BuildContext context) {
    var userProvider = Provider.of<UserTokenProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Get Completed Task"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=> CreateTask()));
      },child: Icon(Icons.add),),
      body: FutureProvider.value(
          value: TaskServices().getInCompletedTask(userProvider.getToken().toString()),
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
                    }, icon: Icon(Icons.edit))
                  ],
                ),
              );
            },);
          },
      ),
    );
  }
}
