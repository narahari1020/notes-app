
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
  String  Wrong="error";
  //homescreenstate({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    appBar: AppBar(

      title: Text("welcome!", style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,fontStyle: FontStyle.normal)),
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
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.max,
            children: [
               SizedBox(height: 16),
               ElevatedButton(
                onPressed: () {
                  Navigator.push(context, 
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
  State<loginpage>createState()=>loginpagestate();
}
class loginpagestate extends State<loginpage>{
  TextEditingController userid=TextEditingController();
  TextEditingController password=TextEditingController();
  String displaytext="";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Login", style: TextStyle(fontSize: 30, fontWeight: FontWeight.w500, fontFeatures: [FontFeature.oldstyleFigures()])),
        centerTitle:true,
      ),
      body:Center(child: Card(
        elevation: 5,
        shape: BeveledRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: userid,
                decoration: InputDecoration(
                  labelText: "User ID",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),
              TextField(
                controller: password,
                decoration: InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder(),
                ),
                obscureText: true,
              ),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                   
                    if(userid.text=="admin" && password.text=="admin123"){
                    
                       Navigator.push(context, 
                MaterialPageRoute(builder:(context)=>Dashboard()));
                    } else{
                      displaytext="Wrong";
                    }
                  });
                },
                child: Text("Login", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ),
              SizedBox(height: 16),
              MaterialButton(color: Colors.blue,
              textColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),),
              child:(Text("Don't have an account? Sign up", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),)),
              onPressed: (){
                setState(() {
                  displaytext="Sign up functionality not implemented yet.";
                });
              },
              ),
              SizedBox(height: 20),
              // ignore: unrelated_type_equality_checks
              Text(displaytext, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: (displaytext=="Wrong" || displaytext=="Sign up functionality not implemented yet.")  ? Colors.red : Colors.green),)
            ],
          ),
        ),
      ),
      )
      ,
    );
  }}
  class Dashboard extends StatelessWidget{
    const Dashboard({super.key});
    @override
    Widget build(BuildContext context){
      return Scaffold(
        appBar: AppBar(
          title: Text("Dashboard", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
          centerTitle: true,
        ),
        body: Center(
          child: Text("Welcome to the Dashboard!", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),),
        ),
      );}}
*/

