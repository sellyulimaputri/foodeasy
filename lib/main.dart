// ignore_for_file: use_key_in_widget_constructors, unused_import

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'auth/firebase_options.dart';
import 'auth/login_page.dart';
import 'bottom_nav_page.dart';
import 'auth/register_page.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

export 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
export 'package:flutter/material.dart';
export 'package:firebase_auth/firebase_auth.dart';
export 'home_page.dart';
export 'views/menu/menu_page.dart';
export 'views/category/category_page.dart';
export 'controller/menu_service.dart';
export 'model/menu_model.dart';
export 'views/menu/menu_form_page.dart';
export 'views/menu/menu_detail_page.dart';
export 'controller/category_service.dart';
export 'model/category_model.dart';
export 'views/category/category_form_page.dart';
export 'package:cloud_firestore/cloud_firestore.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginPage(), // set halaman login sebagai halaman pertama
      routes: {
        '/home': (context) =>
            BottomNavPage(), // rute untuk halaman home setelah login
        '/login': (context) => LoginPage(),
        '/register': (context) => RegisterPage(),
        // '/add-menu': (context) => MenuFormPage(), // rute untuk tambah menu
      },
    );
  }
}
