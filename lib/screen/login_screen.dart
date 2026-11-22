import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sensowell_app/screen/sign_in_screen.dart';
import 'package:sensowell_app/screen/sign_up_screen.dart';
import 'package:sensowell_app/theme/app_images.dart';
import 'package:sensowell_app/widgets/sensowell_buttons.dart';

const _photoOverlay = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [Color(0xD9000000), Colors.transparent, Color(0xD9000000)],
  stops: [0.0, 0.35, 1.0],
);

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            AppImages.loginBackground,
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(gradient: _photoOverlay),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(AppImages.whiteLogo, width: 140),
                  Spacer(),
                  Text(
                    'Better sleep,\nsensed quietly.',
                    style: GoogleFonts.manrope(
                      color: Colors.white,
                      fontSize: 40,
                      height: 1.1,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                  SizedBox(height: 20),
                  SensowellButton(
                    label: 'Get started',
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SignUpScreen(),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 12),
                  SensowellButton(
                    variant: SensowellButtonVariant.secondary,
                    label: 'I already have an account',
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SignInScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
