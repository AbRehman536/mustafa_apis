import 'package:flutter/material.dart';
import 'package:mustafa_api/services/auth.dart';
import 'package:provider/provider.dart';

import '../provider/provider.dart';

class UpdateProfile extends StatefulWidget {
  const UpdateProfile({super.key});

  @override
  State<UpdateProfile> createState() => _UpdateProfileState();
}

class _UpdateProfileState extends State<UpdateProfile> {
  TextEditingController nameController = TextEditingController();
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    var userProvider = Provider.of<UserTokenProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Update Profile"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          TextField(
            controller: nameController,
            decoration: InputDecoration(
              hintText: "Name",
            ),
          ),
          isLoading ? Center(child: CircularProgressIndicator(),)
              :ElevatedButton(onPressed: ()async{
                try{
                  isLoading = true;
                  setState(() {});
                  await AuthService().updateProfile(
                      token: userProvider.getToken().toString(),
                      name: nameController.text.toString())
                      .then((val)async{
                        await AuthService().getProfile(
                            token: userProvider.getToken().toString())
                            .then((value){
                              userProvider.setUser(value);
                              isLoading = false;
                              setState(() {});
                              showDialog(
                                  context: context, builder: (BuildContext context) {
                                    return AlertDialog(
                                      content: Text("Update Successfully"),
                                      actions: [
                                        GestureDetector(
                                            onTap: (){
                                              Navigator.pop(context);
                                            },
                                            child: Text("Okay"))
                                      ],
                                    );
                              },);
                        });
                  });
                }catch(e){
                  isLoading = false;
                  setState(() {});
                  ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(e.toString())));
                }
          }, child: Text("Update Profile"))
        ],
      ),
    );
  }
}
