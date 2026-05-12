import 'package:flutter/material.dart';
import 'package:mustafa_api/views/update_profile.dart';
import 'package:provider/provider.dart';

import '../provider/provider.dart';

class GetProfile extends StatelessWidget {
  const GetProfile({super.key});

  @override
  Widget build(BuildContext context) {
    var userProvider = Provider.of<UserTokenProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child:Column(
          children: [
            Text("Name : ${userProvider.getUser()!.user!.name.toString()}",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),),
            Text("Email : ${userProvider.getUser()!.user!.email.toString()}",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),),
            ElevatedButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=> UpdateProfile()));
            }, child: Text("Update Profile"))
          ],
        ),
      ),
    );
  }
}
