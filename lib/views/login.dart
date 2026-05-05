import 'package:flutter/material.dart';
import 'package:mustafa_api/provider/provider.dart';
import 'package:mustafa_api/services/auth.dart';
import 'package:mustafa_api/views/get_all_task.dart';
import 'package:mustafa_api/views/register.dart';
import 'package:provider/provider.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    var userProvider = Provider.of<UserTokenProvider>(context);
    return Scaffold(
      appBar:AppBar(
        title: Text("Login"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          TextField(controller: email,),
          TextField(controller: password,),
          isLoading ? Center(child: CircularProgressIndicator(),)
              :ElevatedButton(onPressed: ()async{
                try{
                  isLoading = true;
                  setState(() {});
                  await AuthService().loginUser(
                      email: email.text.toString(),
                      password: password.text.toString())
                  .then((value)async{
                    userProvider.setToken(value.token.toString());
                    await AuthService().getProfile(
                        token: userProvider.getToken().toString())
                        .then((value){
                      isLoading = false;
                      setState(() {});
                      showDialog(
                        context: context, builder: (BuildContext context) {
                        return AlertDialog(
                          content: Text("Login Successfully"),
                          actions: [
                            TextButton(onPressed: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context)=>GetAllTask()));
                            }, child: Text("Okay"))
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
          }, child: Text("Login")),
          ElevatedButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=> Register()));
          }, child: Text("Register"))
        ],
      ),
    );
  }
}
