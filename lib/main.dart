// import 'package:flutter/material.dart';
// import 'package:sikkim_app/firebase_options.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:sikkim_app/auth_gate.dart';
// import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';
//
// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//
//   await Firebase.initializeApp(
//     options: DefaultFirebaseOptions.currentPlatform,
//   );
//   MapboxOptions.setAccessToken("pk.eyJ1IjoicHJpdGkwMCIsImEiOiJjbHkxN25qaG0wdTBsMmlwd25jZTY2bHc2In0.Nr_2r1NZvA6_sW1oUJd_sw"
//   );
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: AuthGate(), // user sees AuthGate first
//     );
//   }
// }

// main.dart
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';
import 'firebase_options.dart';
import 'auth_gate.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  MapboxOptions.setAccessToken(
    'sk.eyJ1Ijoic2h1YnUtYXBwIiwiYSI6ImNsdjY0emE0YjBicGsybG1jcmc5Z3l1NDAifQ.0Ww7KInZ_W1JtWRBz82lTg',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Monastery360',
      home: AuthGate(),
    );
  }
}
