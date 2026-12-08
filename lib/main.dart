import 'package:flutter/material.dart';
import 'package:my_app/View/Home_View.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // scrollBehavior: MaterialScrollBehavior().copyWith(
      //   dragDevices: {PointerDeviceKind.mouse, PointerDeviceKind.touch},
      // ),
      home: LayoutBuilder(
        builder: (context, BoxConstraints box) {
          return HomePage();
        },
      ),
    );
  }
}
