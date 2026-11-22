import 'package:material_ui/material_ui.dart';

class SignInScreen extends StatelessWidget {        // SignInScreen or SignUpScreen
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),                              // gives you a free back arrow
      body: Center(
        child: Text('Sign in'),                         // 'Sign in' or 'Sign up'
      ),
    );
  }
}