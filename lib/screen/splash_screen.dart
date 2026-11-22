import 'package:material_ui/material_ui.dart';
import 'package:sensowell_app/screen/login_screen.dart';
import 'package:sensowell_app/theme/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override

  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3) , ()
    {
      if(mounted){
        Navigator.pushReplacement(
          context, 
          MaterialPageRoute(builder: (context) => const LoginScreen()), 
        );
      }
    }
    
    
    );

  }
@override 
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: AppColors.graphiteBlueGradient),
        child: Center(
          child: Image.asset('assets/images/logos/logo_white.png', width: 160),
        ),
      ),
    );
  }
}
