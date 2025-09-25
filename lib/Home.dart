import 'package:flutter/material.dart';

import 'Screens/SignIn.dart';
import 'Screens/splash_screen.dart';

class Home extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SignIn(), 
      // body: SignInOne(),
    );
  }
}
