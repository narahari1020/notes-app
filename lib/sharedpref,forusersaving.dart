// //import'userauthentication.dart';
// //import 'package:flutter/foundation.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// import 'package:flutter/material.dart';

// void main() {
//   runApp(const myapp());
// }

// class myapp extends StatelessWidget {
//   const myapp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: HomeScreen(),
//     );
//   }
// }

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title:  Text(
//           "Welcome!",
//           style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
//         ),
//         centerTitle: true,
//       ),
//       body: Center(
       
//           child: Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 ElevatedButton(
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => const LoginPage()),
//                     );
//                   },
//                   child:  Text(
//                     "Let's get started",
//                     style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//                   ),
//                 ),
//               ],
//             ),
//           ),
        
//       ),
//     );
//   }
// }

// class LoginPage extends StatefulWidget {
//   const LoginPage({super.key});

//   @override
  
//   State<LoginPage> createState() => _LoginPageState();
// }

// class _LoginPageState extends State<LoginPage> {
//   TextEditingController userIdController = TextEditingController();
//   TextEditingController passwordController = TextEditingController();
//   String displayText = "";
//   //var listofusers = UserManager();// this can be used to access the list of users and their credentials.
//    var listofusers=[];
//   var listofpasswords=[];
//   var map={};
  


//   @override
//   void initState() { 
//     super.initState();
//     _loadUserData();
//   }
//   Future<void> _loadUserData() async {
//     final prefs = await SharedPreferences.getInstance();  // Load user data from SharedPreferences if needed
//    String? SavedUsers = prefs.getString('users');
//    if(SavedUsers != null) {
//     SavedUsers=SavedUsers.replaceAll(new RegExp(r'[{}]'), '');
//     List<String> entries = SavedUsers.split(', ');
//     for (var entry in entries) {
//       var keyValue = entry.split(': ');
//       if(keyValue.length == 2) {
//         map[keyValue[0]] = keyValue[1];
      
//       }
//     }
//     // Now loadedMap contains the user-password pairs
//     print('Loaded users: $SavedUsers'); // For debugging purposes
//    }
//   }
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title:  Text(
//           "Login",
//           style: TextStyle(fontSize: 30, fontWeight: FontWeight.w500),
//         ),
//         centerTitle: true,
//       ),
//       body: Center(
//         child: Card(
//           elevation: 5,
//           shape: BeveledRectangleBorder(
//             borderRadius: BorderRadius.circular(10),
//           ),
//           child: Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 TextField(
//                   controller: userIdController,
//                   decoration: const InputDecoration(
//                     labelText: "User ID",
//                     border: OutlineInputBorder(),
//                   ),
//                 ),
//                  SizedBox(height: 30),
//                 TextField(
//                   controller: passwordController,
//                   decoration: const InputDecoration(
//                     labelText: "Password",
//                     border: OutlineInputBorder(),
//                   ),
//                   obscureText: true,
//                 ),
//                  SizedBox(height: 30),
//                 ElevatedButton(
//                   onPressed: () {
                    
                    
//                     if( map.containsKey(userIdController.text) && map[userIdController.text]==passwordController.text){
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (context) => Dashboard(
//                             userIdController: userIdController,
//                             passwordController: passwordController,
//                           ),
//                         ),
//                       );
//                     } else {
//                       setState(() {
//                         displayText = "Wrong credentials!";
//                       });
//                     }
//                   },
//                   child:  Text(
//                     "Login",
//                     style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//                   ),
//                 ),
//                  SizedBox(height: 30),
//                 MaterialButton(
//                   color: Colors.blue,
//                   textColor: Colors.white,
//                   padding:
//                       const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child:  Text(
//                     "Don't have an account? Sign up",
//                     style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                   ),
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => Signup(
//                           listofusers: listofusers,
//                           listofpasswords: listofpasswords,
//                           map: map,
//                           userIdController: userIdController,
//                           passwordController: passwordController,
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//                 SizedBox(height: 30),
//                 Text(
//                   displayText,
//                   style: TextStyle(
//                     fontSize: 20,
//                     fontWeight: FontWeight.bold,
//                     color: displayText.contains("Wrong") ||
//                             displayText.contains("Sign up")
//                         ? const Color.fromARGB(255, 221, 50, 38)
//                         : const Color.fromARGB(255, 25, 168, 30),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
                
                  

// class Dashboard extends StatelessWidget {
//   final TextEditingController userIdController;
//   final TextEditingController passwordController;

//   const Dashboard({super.key, required this.userIdController, required this.passwordController});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           "Dashboard",
//           style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
//         ),
//         centerTitle: true,
//       ),
//       body: Center(
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             const Text(
//               "Welcome to the Dashboard!",
//               style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: () {
//                 userIdController.clear();
//                 passwordController.clear();
//                 Navigator.pop(context);
//               },
//               child: const Text("Logout"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
// class Signup extends StatefulWidget {
//   final List listofusers;
//   final List listofpasswords;
//   final Map map;
//   final TextEditingController userIdController;
//   final TextEditingController passwordController;


//   const Signup({
//     super.key,
//     required this.listofusers,
//     required this.listofpasswords,
//     required this.map,
//     required this.passwordController,
//     required this.userIdController,
//   });

//   @override
//   State<Signup> createState() => _SignupState();
// }

// class _SignupState extends State<Signup> {

//   final TextEditingController newUserController = TextEditingController();
//   final TextEditingController newPasswordController = TextEditingController();
//   final TextEditingController passwordController=TextEditingController();
//   final TextEditingController userIdController=TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           "Sign Up",
//           style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          
//         ),
//         centerTitle: true,
       
    
//       ),
//       body: Center(
//         child: Card(
//           elevation: 5,
//           shape: BeveledRectangleBorder(
//             borderRadius: BorderRadius.circular(10),
//           ),
//           child: Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 TextField(
//                   controller: newUserController,
//                   decoration: const InputDecoration(
//                     labelText: "New User ID",
//                     border: OutlineInputBorder(),
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//                 TextField(
//                   controller: newPasswordController,
//                   decoration: const InputDecoration(
//                     labelText: "New Password",
//                     border: OutlineInputBorder(),
//                   ),
//                   obscureText: true,
//                 ),
//                 const SizedBox(height: 30),
//                 ElevatedButton(
//                   onPressed: () async {
//                     String newUser = newUserController.text.trim();
//                     String newPass = newPasswordController.text;

//                     if (newUser.isNotEmpty && newPass.isNotEmpty) {
//                       widget.listofusers.add(newUser);
//                       widget.listofpasswords.add(newPass);
//                       widget.map[newUser] = newPass;
//                     userIdController.clear();
//                      passwordController.clear();
//                      final prefs= await SharedPreferences.getInstance();
//                      await prefs.setString('users', widget.map.toString());
//                      ScaffoldMessenger.of(context).showSnackBar(
//                        const SnackBar(content: Text('Sign up successful! Please log in.')),);


//                      // Navigator.pop(context,); // go back to login
                    
//                     }
//                   },
//                   child: const Text(
//                     "Register",
//                     style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

               
              
               


              
      