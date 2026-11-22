import 'package:material_ui/material_ui.dart';

class SignUpScreen extends StatelessWidget {        // SignInScreen or SignUpScreen
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),                              // gives you a free back arrow
      body: Center(
        child: Text('Sign up'),                         // 'Sign in' or 'Sign up'
      ),
    );
  }
}