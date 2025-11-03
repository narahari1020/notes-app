// import 'dart:convert';// this is for jsonEncode and jsonDecode.
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   Future<String?> _getLoggedInUser() async {
//     final prefs = await SharedPreferences.getInstance();
//     return prefs.getString('logged_in_user');
//   }

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: FutureBuilder<String?>(
//         future: _getLoggedInUser(),
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Scaffold(
//               body: Center(child: CircularProgressIndicator()),
//             );
//           } else if (snapshot.hasData && snapshot.data != null) {
//             return Dashboard(user: snapshot.data!);
//           } else {
//             return const HomeScreen();
//           }
//         },
//       ),
//     );
//   }
// }

// // Home Screen
// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Welcome!", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
//         centerTitle: true,
//       ),
//       body: Center(
//         child: ElevatedButton(
//           onPressed: () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => const LoginPage()),
//             );
//           },
//           child: const Text("Let's get started", style: TextStyle(fontSize: 20)),
//         ),
//       ),
//     );
//   }
// }

// // Login Page
// class LoginPage extends StatefulWidget {
//   const LoginPage({super.key});

//   @override
//   State<LoginPage> createState() => _LoginPageState();
// }

// class _LoginPageState extends State<LoginPage> {
//   final TextEditingController _userController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   bool _rememberMe = false;
//   String _message = "";
//   Map<String, String> _users = {};

//   @override
//   void initState() {
//     super.initState();
//     _loadUsers();
//   }

//   Future<void> _loadUsers() async {
//     final prefs = await SharedPreferences.getInstance();
//     final savedUsers = prefs.getString('users');
//     if (savedUsers != null) {
//       _users = Map<String, String>.from(jsonDecode(savedUsers));
//     }
//   }

//   Future<void> _saveUsers() async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setString('users', jsonEncode(_users));
//   }

//   Future<void> _setLoggedInUser(String user) async {
//     final prefs = await SharedPreferences.getInstance();
//     if (_rememberMe) {
//       await prefs.setString('logged_in_user', user);
//     } else {
//       await prefs.remove('logged_in_user');
//     }
//   }

//   void _login() async {
//     final user = _userController.text.trim();
//     final pass = _passwordController.text;

//     if (_users.containsKey(user) && _users[user] == pass) {
//       await _setLoggedInUser(user);
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (context) => Dashboard(user: user)),
//       );
//     } else {
//       setState(() {
//         _message = "Wrong credentials!";
//       });
//     }
//   }

//   void _navigateToSignup() async {
//     final result = await Navigator.push(
//       context,
//       MaterialPageRoute(builder: (context) => Signup(users: _users)),
//     );
//     if (result != null) {
//       setState(() {
//         _message = result;
//       });
//       await _saveUsers();
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Login", style: TextStyle(fontSize: 28)),
//         centerTitle: true,
//       ),
//       body: Center(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(16),
//           child: Card(
//             elevation: 5,
//             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   TextField(
//                     controller: _userController,
//                     decoration: const InputDecoration(labelText: "User ID", border: OutlineInputBorder()),
//                   ),
//                   const SizedBox(height: 16),
//                   TextField(
//                     controller: _passwordController,
//                     decoration: const InputDecoration(labelText: "Password", border: OutlineInputBorder()),
//                     obscureText: true,
//                   ),
//                   const SizedBox(height: 8),
//                   Row(
//                     children: [
//                       Checkbox(
//                         value: _rememberMe,
//                         onChanged: (value) {
//                           setState(() {
//                             _rememberMe = value ?? false;
//                           });
//                         },
//                       ),
//                       const Text("Remember Me")
//                     ],
//                   ),
//                   const SizedBox(height: 16),
//                   ElevatedButton(
//                     onPressed: _login,
//                     child: const Text("Login"),
//                   ),
//                   const SizedBox(height: 12),
//                   TextButton(
//                     onPressed: _navigateToSignup,
//                     child: const Text("Don't have an account? Sign up"),
//                   ),
//                   const SizedBox(height: 12),
//                   if (_message.isNotEmpty)
//                     Text(_message, style: TextStyle(color: _message.contains("Wrong") ? Colors.red : Colors.green)),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// // Signup Page
// class Signup extends StatefulWidget {
//   final Map<String, String> users;
//   const Signup({super.key, required this.users});

//   @override
//   State<Signup> createState() => _SignupState();
// }

// class _SignupState extends State<Signup> {
//   final TextEditingController _newUserController = TextEditingController();
//   final TextEditingController _newPassController = TextEditingController();

//   void _register() {
//     final newUser = _newUserController.text.trim();
//     final newPass = _newPassController.text;

//     if (newUser.isEmpty || newPass.isEmpty) return;

//     if (widget.users.containsKey(newUser)) {
//       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('User ID already exists!')));
//       return;
//     }

//     widget.users[newUser] = newPass;
//     Navigator.pop(context, "Sign up successful! Please log in.");
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Sign Up", style: TextStyle(fontSize: 28)), centerTitle: true),
//       body: Center(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(16),
//           child: Card(
//             elevation: 5,
//             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   TextField(
//                     controller: _newUserController,
//                     decoration: const InputDecoration(labelText: "New User ID", border: OutlineInputBorder()),
//                   ),
//                   const SizedBox(height: 16),
//                   TextField(
//                     controller: _newPassController,
//                     decoration: const InputDecoration(labelText: "New Password", border: OutlineInputBorder()),
//                     obscureText: true,
//                   ),
//                   const SizedBox(height: 16),
//                   ElevatedButton(onPressed: _register, child: const Text("Register")),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// // Dashboard
// class Dashboard extends StatelessWidget {
//   final String user;
//   const Dashboard({super.key, required this.user});

//   Future<void> _logout(BuildContext context) async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.remove('logged_in_user');
//     Navigator.pushAndRemoveUntil(
//       context,
//       MaterialPageRoute(builder: (context) => const HomeScreen()),
//       (route) => false,
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Dashboard", style: TextStyle(fontSize: 28)), centerTitle: true),
//       body: Center(
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Text("Welcome, $user!", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
//             const SizedBox(height: 20),
//             ElevatedButton(onPressed: () => _logout(context), child: const Text("Logout")),
//           ],
//         ),
//       ),
//     );
//   }
// }
