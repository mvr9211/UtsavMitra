import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_options.dart';
import 'screens/add_donation_screen.dart';
import 'screens/view_donors_screen.dart';
import 'screens/add_expense_screen.dart';
import 'screens/view_expenses_screen.dart';
import 'screens/summary_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/auth_wrapper.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
//import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'l10n/app_localizations.dart';
import 'providers/language_provider.dart';
import 'package:provider/provider.dart';
import 'providers/theme_provider.dart';
//import 'screens/complete_mandal_profile_screen.dart';
import 'screens/splash_screen.dart';


void main() async {
WidgetsFlutterBinding.ensureInitialized();

await Firebase.initializeApp(
options: DefaultFirebaseOptions.currentPlatform,
);

//runApp(const MyApp());
/*
runApp(
  ChangeNotifierProvider(
    create: (_) => ThemeProvider(),
    child: const MyApp(),
  ),
);
*/
runApp(

  MultiProvider(

    providers: [

      ChangeNotifierProvider(
        create: (_) => ThemeProvider(),
      ),

      ChangeNotifierProvider(
        create: (_) => LanguageProvider(),
      ),

    ],

    child: const MyApp(),

  ),

);

}

class MyApp extends StatelessWidget {
const MyApp({super.key});

@override
Widget build(BuildContext context) {
  /*
return MaterialApp(
debugShowCheckedModeBanner: false,
title: 'Mandal Manager',
theme: ThemeData(
colorScheme: ColorScheme.fromSeed(
seedColor: Colors.orange,
),
),

/*
home: FirebaseAuth.instance.currentUser != null
    ? const DashboardScreen()
    : const LoginScreen(),

    */

    home: const AuthWrapper(),


/*
    home: StreamBuilder<User?>(
  stream: FirebaseAuth.instance.authStateChanges(),
  builder: (context, snapshot) {

    if (snapshot.connectionState == ConnectionState.waiting) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (snapshot.hasData) {
      return const DashboardScreen();
    }

    return const LoginScreen();
  },
),

*/
);
*/
return Consumer2<ThemeProvider, LanguageProvider>(
  builder: (
  context,
  themeProvider,
  languageProvider,
  child,
) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      title: "Mandal Manager",
      locale: languageProvider.locale,

      themeMode: themeProvider.themeMode,
/*
      localizationsDelegates: const [

  AppLocalizations.delegate,

  GlobalMaterialLocalizations.delegate,

  GlobalWidgetsLocalizations.delegate,

  GlobalCupertinoLocalizations.delegate,

],

*/

localizationsDelegates: [

  AppLocalizations.delegate,

  GlobalMaterialLocalizations.delegate,

  GlobalWidgetsLocalizations.delegate,

  GlobalCupertinoLocalizations.delegate,

],
supportedLocales: const [

  Locale('en'),

  Locale('mr'),

],

      //--------------------------------------------------
      // Light Theme
      //--------------------------------------------------

      theme: ThemeData(

        brightness: Brightness.light,

        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepOrange,
          brightness: Brightness.light,
        ),

        useMaterial3: true,

        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.deepOrange,
          foregroundColor: Colors.white,
        ),

      ),

      //--------------------------------------------------
      // Dark Theme
      //--------------------------------------------------

     /* darkTheme: ThemeData(

        brightness: Brightness.dark,

        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepOrange,
          brightness: Brightness.dark,
        ),

        useMaterial3: true,

      ),*/
      darkTheme: ThemeData(
  brightness: Brightness.dark,
  useMaterial3: true,

  scaffoldBackgroundColor: const Color(0xFF121212),

  colorScheme: const ColorScheme.dark(
    primary: Color(0xFFFF8C00),       // Orange
    secondary: Color(0xFFFFA726),
    surface: Color(0xFF1E1E1E),
    onPrimary: Colors.white,
    onSurface: Colors.white,
  ),

  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF1A1A1A),
    foregroundColor: Colors.white,
    elevation: 0,
    centerTitle: true,
  ),

  cardColor: const Color(0xFF1E1E1E),

  dividerColor: const Color(0xFF2C2C2C),

  iconTheme: const IconThemeData(
    color: Color(0xFFFF8C00),
  ),

  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: Colors.white),
    bodyMedium: TextStyle(color: Colors.white70),
    titleLarge: TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.bold,
    ),
  ),

  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: const Color(0xFF1E1E1E),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.grey.shade700),
      borderRadius: BorderRadius.circular(12),
    ),
    focusedBorder: const OutlineInputBorder(
      borderSide: BorderSide(
        color: Color(0xFFFF8C00),
        width: 2,
      ),
      borderRadius: BorderRadius.all(Radius.circular(12)),
    ),
    labelStyle: const TextStyle(color: Colors.white70),
  ),
),

      //home: const AuthWrapper(),
      home: const SplashScreen(),

    );

  },
);
}
}




/*
class LoginScreen extends StatefulWidget {
const LoginScreen({super.key});

@override
State<LoginScreen> createState() => _LoginScreenState();
}

*/
/*
class _LoginScreenState extends State<LoginScreen> {
final emailController = TextEditingController();
final passwordController = TextEditingController();

Future<void> login() async {
try {
await FirebaseAuth.instance.signInWithEmailAndPassword(
email: emailController.text.trim(),
password: passwordController.text.trim(),
);


  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (_) => const DashboardScreen(),
    ),
  );
} catch (e) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(e.toString())),
  );
}


}

@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text("Mandal Login")),
body: Padding(
padding: const EdgeInsets.all(20),
child: Column(
children: [
TextField(
controller: emailController,
decoration:
const InputDecoration(labelText: "Email"),
),
TextField(
controller: passwordController,
obscureText: true,
decoration:
const InputDecoration(labelText: "Password"),
),
const SizedBox(height: 20),
ElevatedButton(
onPressed: login,
child: const Text("Login"),
),
TextButton(
onPressed: () {
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (_) => const RegisterScreen(),
  ),
);
},
child: const Text("Register Mandal"),
)
],
),
),
);
}
}


*/

/*
class RegisterScreen extends StatefulWidget {
const RegisterScreen({super.key});

@override
State<RegisterScreen> createState() =>
_RegisterScreenState();
}

*/

/*

class _RegisterScreenState extends State<RegisterScreen> {
final mandalController = TextEditingController();
final addressController = TextEditingController();
final emailController = TextEditingController();
final passwordController = TextEditingController();

Future<void> register() async {
try {
UserCredential credential =
await FirebaseAuth.instance
.createUserWithEmailAndPassword(
email: emailController.text.trim(),
password: passwordController.text.trim(),
);


  await FirebaseFirestore.instance
      .collection("mandals")
      .doc(credential.user!.uid)
      .set({

  "mandalName": mandalController.text.trim(),

  "address": addressController.text.trim(),

  "email": emailController.text.trim(),

  "createdAt": FieldValue.serverTimestamp(),

});

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Registration Successful"),
    ),
  );
  Navigator.pop(context);

  
  
  /*
  Navigator.pushReplacement(
  context,
  MaterialPageRoute(
    builder: (_) => const CompleteMandalProfileScreen(),
  ),
  
);
*/

  

} catch (e) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(e.toString())),
  );
}


}

@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: const Text("Register Mandal"),
),
body: SingleChildScrollView(
padding: const EdgeInsets.all(20),
child: Column(
children: [
TextField(
controller: mandalController,
decoration: const InputDecoration(
labelText: "Mandal Name",
),
),
TextField(
controller: addressController,
decoration: const InputDecoration(
labelText: "Address",
),
),
TextField(
controller: emailController,
decoration: const InputDecoration(
labelText: "Email",
),
),
TextField(
controller: passwordController,
obscureText: true,
decoration: const InputDecoration(
labelText: "Password",
),
),
const SizedBox(height: 20),
ElevatedButton(
onPressed: register,
child: const Text("Register"),
),
],
),
),
);
}
}

*/
/*
class HomeScreen extends StatelessWidget {
const HomeScreen({super.key});

Future<void> logout(BuildContext context) async {
await FirebaseAuth.instance.signOut();

/*
Navigator.pushReplacement(
  context,
  MaterialPageRoute(
    builder: (_) => const LoginScreen(),
  ),
);
*/

final uid = FirebaseAuth.instance.currentUser!.uid;

final doc = await FirebaseFirestore.instance
    .collection("mandals")
    .doc(uid)
    .get();

final data = doc.data();

if (data != null &&
    (data["profileCompleted"] ?? false)) {

  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (_) => const HomeScreen(),
    ),
  );

} else {

  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
       builder: (_) => const HomeScreen(),
    ),
  );

}

} 

@override
Widget build(BuildContext context) {
final user = FirebaseAuth.instance.currentUser;


return Scaffold(
  appBar: AppBar(
    title: const Text("Mandal Dashboard"),
    actions: [
      IconButton(
        onPressed: () => logout(context),
        icon: const Icon(Icons.logout),
      )
    ],
  ),
  body: Padding(
    padding: const EdgeInsets.all(20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          "Welcome",
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),

        FutureBuilder<DocumentSnapshot>(
        future: FirebaseFirestore.instance
        .collection("mandals")
        .doc(user!.uid)
        .get(),
        builder: (context, snapshot) {


        if (!snapshot.hasData) {
          return const CircularProgressIndicator();
        }

        final data =
            snapshot.data!.data()
                as Map<String, dynamic>;

        return Text(
          data["mandalName"] ?? "",
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.orange,
        ),
      );


},
),
 

const SizedBox(height: 20),


        ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const AddDonationScreen(),
              ),
            );
          },
          child: const Text("Add Donation"),
        ),

        const SizedBox(height: 15),

        ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const ViewDonorsScreen(),
              ),
            );
          },
          child: const Text("View Donors"),
        ),

        const SizedBox(height: 15),

        ElevatedButton(
          onPressed: () {
          Navigator.push(
          context,
          MaterialPageRoute(
          builder: (_) => const AddExpenseScreen(),
        ),
      );
  },
child: const Text("Add Expense"),
        ),

        const SizedBox(height: 15),

      ElevatedButton(
        onPressed: () {
        Navigator.push(
        context,
        MaterialPageRoute(
        builder: (_) => const ViewExpensesScreen(),
        ),
        );
        },
        child: const Text("View Expenses"),
        ),
        const SizedBox(height: 15),
      ElevatedButton(
        onPressed: () {
        Navigator.push(
        context,
        MaterialPageRoute(
        builder: (_) => const SummaryScreen(),
        ),
        );
      },
      child: const Text("Summary"),
    ),
    
      ],
    ),
  ),
);


}
}

*/