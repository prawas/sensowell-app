import 'package:material_ui/material_ui.dart';
import 'package:sensowell_app/theme/app_colors.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration :BoxDecoration(
          gradient : AppColors.graphiteBlueGradient,
          
        ),
            child: Center(
              child: Image.asset(
                'assets/images/logos/logo_white.png',
                width:160
                
                
              ),
              
            )
             
      )
    );
  }
}
