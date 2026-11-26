import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sensowell_app/screen/home_screen.dart';
import 'package:sensowell_app/screen/reset_screen.dart';
import 'package:sensowell_app/screen/sign_up_screen.dart';
import 'package:sensowell_app/theme/app_colors.dart';
import 'package:sensowell_app/theme/app_text_styles.dart';
import 'package:sensowell_app/widgets/sensowell_buttons.dart';
import 'package:sensowell_app/widgets/sensowell_text_field.dart';

class SignInScreen extends StatelessWidget {
  // SignInScreen or SignUpScreen
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: AppColors.graphiteBlueGradient),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. back button (for now: just a Text('<') placeholder)
                SensowellBackButton(),
                SizedBox(height: 70),
                // 2. small label 'LOG IN'
                Text('LOG IN', style: AppTextStyles.eyebrow),
                // 3. headline 'Welcome back'
                SizedBox(height: 8),
                Text(
                  'Welcome Back',
                  style: GoogleFonts.manrope(
                    color: AppColors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.w300,
                    letterSpacing: -1.0,
                  ),
                ),
                SizedBox(height: 32),
                // 4. label 'EMAIL' + placeholder box
                SensowellTextField(
                  label: 'E-MAIL',

                  hint: 'name@example.com',
                  keyboardType: TextInputType.emailAddress,
                ),

                // 5. label 'PASSWORD' + placeholder box
                SizedBox(height: 20),
                SensowellTextField(label: 'PASSWORD', hint: 'Your Password', isPassword:true ),

                // 6. 'Forgot password?' aligned right
                Align(
                  alignment: Alignment.centerRight,
                  child: SensowellTextLink(
                    label: 'Forgot password?',
                    onPressed: () {
                      Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ResetScreen(),
                      ),
                    );
                    },
                  ),
                ),
                // 7. Spacer() pushes everything under it to the end of the page
                Spacer(),
                // 8. SensowellButton 'Log in'
                SensowellButton(
                  label: "Log in",
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HomeScreen(),
                      ),
                    );
                  },
                ),

                // 9. 'New here? Create an account'
                SizedBox(height: 5),
                Center(
                  child: SensowellTextLink(
                    label: 'New here? Create an account',
                    onPressed: () {
                       Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SignUpScreen(),
                      ),
                    );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
