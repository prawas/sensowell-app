import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatelessWidget {        // SignInScreen or SignUpScreen
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),                              // gives you a free back arrow
      body: Center(
        
        child: Text('Home Screen'),                         // 'Sign in' or 'Sign up'
      ),
    );
  }
}