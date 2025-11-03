/*import 'package:flutter/material.dart';

void main(){
  runApp(myapp());
}
class myapp extends StatelessWidget{
  const myapp ({super.key});
  @override
  Widget build (BuildContext context){
  return const MaterialApp(
    debugShowCheckedModeBanner:false,
    home: homescreen()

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
class loginpage extends StatelessWidget {
  const loginpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Login"),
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
                  const TextField(
                    decoration: InputDecoration(
                      labelText: 'Login ID',
                      border: InputBorder.none,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const TextField(
                    obscureText: true,//hides the text
                    decoration: InputDecoration(
                      labelText: 'Password',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      print("Login pressed");
                      // Later: Add validation + navigation
                    },
                    child: const Text("Login"),
                  ),
                  const SizedBox(height: 10),
                  TextButton(
                    onPressed: () {
                      print("Navigate to Register");
                      // Later: Push to Register page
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
}
*/