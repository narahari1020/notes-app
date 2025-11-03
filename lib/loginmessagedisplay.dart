/*//import 'dart:math';

import 'package:flutter/material.dart';

void main(){
  runApp(myapp());
}
class myapp extends StatelessWidget{
  const myapp ({super.key});
  @override
  Widget build (BuildContext context){
  return const MaterialApp(
    debugShowCheckedModeBanner:false,
    home: homescreen()// homescreen class is the homescreen of the app.

  );
}}
 class homescreen extends StatefulWidget{
  const homescreen({super.key});
  @override
  State<homescreen>createState()=>homescreenstate();
 }
 class homescreenstate extends State<homescreen>{
  //homescreenstate({super.key});
  @override
  // TODO: implement widget
  Widget build(BuildContext context){

    return Scaffold(
      appBar: AppBar(
        title: Text("welcome!", style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Center(
        child: Card(
          elevation: 5,
          shape: BeveledRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                 SizedBox(height: 16),
                 ElevatedButton(
                  onPressed: () {Navigator.push(context, 
MaterialPageRoute(builder:(context)=>loginpage()));
                    

                    // Add your button logic here
                  },
                  child:Text("Let's get started", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

 }
class loginpage extends StatefulWidget {
  const loginpage({super.key});
  

  @override
  State<loginpage>createState()=>loginpageState();}
  
  class loginpageState extends State<loginpage>{
    final TextEditingController idcontroller=TextEditingController();
    final TextEditingController passwordcontroller=TextEditingController();
    String message="";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Login",style: TextStyle(fontSize: 20,fontStyle: FontStyle.italic,fontWeight: FontWeight.w900),),
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(  // Helps if keyboard pops up
          child: Card(
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: idcontroller,
                    decoration: InputDecoration(
                      labelText: 'Login ID',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller:passwordcontroller,
                    obscureText: true,//hides the text
                    decoration: const InputDecoration(
                      labelText: 'Password',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {  String id=idcontroller.text;
                      String password=passwordcontroller.text;
                      setState(() {
                        if(id=="admin" && password=="admin123"){
                      message="Login Successful";
                      
                      // Later: Add validation + navigation
                    }
                    else{
                      message="Login Failed";
                    }
                      });
                      
                     // Navigator.push(context,
                    
                    },
                    child: const Text("Login"),
                  ),
                  const SizedBox(height: 20),
                  Text(message,style: TextStyle(fontSize: 20,color: Colors.red,fontWeight: FontWeight.bold),),
                  const SizedBox(height: 10),
                  TextButton(
                    onPressed: () {
                      setState(() {
                        message = "service not available at the moment";
                      });
                    },
                    child: const Text("Don’t have an account? Register"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}*/
