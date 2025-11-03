import 'dart:io';

class User {
  String? username;
  String? password;

  User(this.username, this.password);

  /// Ask for a username from stdin and return it.
  String askUsername() {
    username = stdin.readLineSync()!.trim();
    return username!;
  }

  /// Ask for a password from stdin and return it.
  String askPassword() {
   password = stdin.readLineSync()!;
    return password!;
  }
}

class UserManager {
  // Data stores
  final List<String> usernames = [];
  final List<String> passwords = [];
  final Map<String, String> maps = {};

  /// Register a new user.
  void register() {
    User tempUser = User("", "");

    String newUsername = tempUser.askUsername();
    // Prevent empty or duplicate usernames
    if (newUsername.isEmpty) {
      print("❌ Username cannot be empty.");
      return;
    }
    if (usernames.contains(newUsername)) {
      print("❌ Username already exists.");
      return;
    }

    String newPassword = tempUser.askPassword();
    if (newPassword.isEmpty) {
      print("❌ Password cannot be empty.");
      return;
    }

    // Save to stores
    usernames.add(newUsername);
    passwords.add(newPassword);
    maps[newUsername] = newPassword;

    print("✅ Registration successful for '$newUsername'.");
  }

  /// Login an existing user.
  void login() {
    stdout.write("Enter username: ");
    String loginUsername = stdin.readLineSync()!.trim();

    stdout.write("Enter password: ");
    String loginPassword = stdin.readLineSync()!;

    if (maps.containsKey(loginUsername) &&
        maps[loginUsername] == loginPassword) {
      print("✅ Login successful! Welcome, $loginUsername.");
    } else {
      print("❌ Invalid username or password.");
    }
  }
}

// void main() {
//   UserManager manager = UserManager();

//   while (true) {

   
//    // String choice = stdin.readLineSync()!.toLowerCase().trim();

//   //   if (choice == "register") {
//   //     manager.register();
//   //   } else if (choice == "login") {
//   //     manager.login();
//   //   } else if (choice == "exit") {
//   //     print("👋 Exiting program.");
//   //     break;
//   //   } else {
//   //     print("❌ Unknown option.");
//   //   }
//   // }
// }
