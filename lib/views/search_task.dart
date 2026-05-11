import 'package:flutter/material.dart';
import 'package:mustafa_api/models/taskListing.dart';
import 'package:mustafa_api/services/task.dart';
import 'package:provider/provider.dart';

import '../provider/provider.dart';

class SearchTask extends StatefulWidget {
  const SearchTask({super.key});

  @override
  State<SearchTask> createState() => _SearchTaskState();
}

class _SearchTaskState extends State<SearchTask> {
  TextEditingController searchController = TextEditingController();
  TaskListingModel? taskListingModel;
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    var userProvider = Provider.of<UserTokenProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Search Task"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          TextField(
            controller: searchController,
            decoration:  InputDecoration(
              hintText: "Search Task",
              suffixIcon: Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10)
              )
            ),
            onChanged: (value)async{
              try{
                isLoading = true;
                taskListingModel = null;
                setState(() {});
                await TaskServices().searchTask(
                    token: userProvider.getToken().toString(),
                    searchTask: searchController.text.toString())
                .then((val){
                  isLoading = false;
                  taskListingModel = val;
                  setState(() {});
                });
              }catch(e){
                isLoading = false;
                setState(() {});
                ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(e.toString())));
              }
            },
          ),
          if(isLoading == true)
            Center(child: CircularProgressIndicator(),),
          if(taskListingModel == null)
            Center(child: Text("No Data Found"),)
          else
            Expanded(child: ListView.builder(
              itemCount: taskListingModel!.tasks!.length,
              itemBuilder: (BuildContext context, int index) {
              return ListTile(
                leading: Icon(Icons.task),
                title: Text(taskListingModel!.tasks![index].description.toString()),
              );
            },))
        ],
      ),
    );
  }
}
