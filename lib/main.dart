import 'package:flutter/material.dart';
import 'package:hello_flutter/screenbackend/screenbackend.dart';

void main(){
  runApp( MyApp());
}
class MyApp extends StatelessWidget{
  const MyApp ({super.key});
  @override
  Widget build (BuildContext context){
  return  MaterialApp(
    debugShowCheckedModeBanner:false,
    title:'Notes App',
    theme:ThemeData(
      primarySwatch:Colors.blueGrey,
    ),
  home: NotesScreenBackend(),
   );
  }}
  
  
  