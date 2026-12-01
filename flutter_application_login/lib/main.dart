import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_login/provider/control.dart';
import 'package:flutter_application_login/provider/mainprovider.dart';
import 'package:flutter_application_login/screens/comdata.dart' as learning;
import 'package:flutter_application_login/screens/selectionpage.dart';
import 'package:flutter_application_login/screens/signin_screen.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (kIsWeb) {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: 'AIzaSyAYfAaP2NON8Rs9tdCa9RsWgz4QgovDevs',
        authDomain: 'academex-dfa37.firebaseapp.com',
        projectId: 'academex-dfa37',
        storageBucket: 'academex-dfa37.appspot.com',
        messagingSenderId: '300967511662',
        appId: '1:300967511662:web:97b7965064d2407547087f',
        measurementId: 'G-17GJ866Y82',
      ),
    );
  } else {
    await Firebase.initializeApp();
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF3157D5),
      brightness: Brightness.light,
    );

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => Loginprovider()),
        ChangeNotifierProvider(create: (_) => MainProvider()),
      ],
      child: MaterialApp(
        title: 'AcademeX',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: colorScheme,
          scaffoldBackgroundColor: const Color(0xFFF7F8FC),
          appBarTheme: const AppBarTheme(
            centerTitle: false,
            elevation: 0,
            backgroundColor: Color(0xFFF7F8FC),
            foregroundColor: Color(0xFF172033),
          ),
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: Color(0xFFE1E5EF)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: Color(0xFFE1E5EF)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(color: colorScheme.primary, width: 1.5),
            ),
          ),
        ),
        routes: {
          '/quiz/python': (_) => learning.QuizScreen(),
          '/quiz/java': (_) => learning.JavaQuizScreen(),
          '/quiz/html': (_) => learning.HtmlQuizScreen(),
          '/quiz/c': (_) => learning.CQuizScreen(),
          '/quiz/cpp': (_) => learning.CppQuizScreen(),
          '/home': (_) => learning.HomePage(),
        },
        home: const AuthGate(),
      ),
    );
  }
}

/// Keeps the signed-in experience in sync with Firebase Authentication.
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (snapshot.hasError) {
          return const Scaffold(
            body: Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text('Unable to verify your session. Please restart the app.'),
              ),
            ),
          );
        }
        return snapshot.data == null ? const SignInScreen() : SelectionPage();
      },
    );
  }
}
