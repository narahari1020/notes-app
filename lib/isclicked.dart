/*import 'package:flutter/material.dart';

void main(){
  runApp(myapp());


}
class myapp extends StatelessWidget{
  const myapp({super.key});
  @override
  Widget build(BuildContext context){
    return const MaterialApp(
    debugShowCheckedModeBanner:false,
    home: Homescreen());


  }
}
class Homescreen extends StatefulWidget{
   const Homescreen({super.key});
   @override
  State<Homescreen>createState()=>Homescreenstate();
}


class Homescreenstate extends State<Homescreen>{
  //String displayText="let's get started";
 
  bool isclicked=false;


  @override
  
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text("Hello!",style: TextStyle(fontSize: 20),),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
         
          children: [
            
          
           // if ( count=true)
            Text(isclicked?"let's get started":"oh you clicked",style: TextStyle(fontSize: 20),),
          //else
            // Text(desplaytext,style: TextStyle(fontSize: 20),),
            
          ElevatedButton(onPressed:(){
         // print("oh you clicked me");
        // print(displayText);
          setState(() {
            isclicked=!isclicked;
            
            
            
            //print(displayText);
          });
          }, child: Text("click here")),
          
          
           ],//children
           
          

        )
      ),
 
    );
  }

}*/