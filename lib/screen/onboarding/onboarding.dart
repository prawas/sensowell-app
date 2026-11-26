import 'package:material_ui/material_ui.dart';
import 'package:sensowell_app/screen/onboarding/steps/privacy_step.dart';
import 'package:sensowell_app/theme/app_colors.dart';
import 'package:sensowell_app/widgets/sensowell_buttons.dart';
import 'package:sensowell_app/screen/onboarding/steps/about_you.dart';
import 'dart:ui';
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  // the remote control for the PageView
  final _controller = PageController();
  // which page we are on (0 = first page)
  int _step = 0;
  // all the steps, in order
  final _steps = [PrivacyStep(), AboutYouStep()];

  // clean up the controller when this screen closes
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _next() {
    // last page? (2 steps = index 0 and 1, so last = length - 1)
    if (_step == _steps.length - 1) {
      // last page: do nothing for now (later: go to Home)
    } else {
      _controller.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  void _back() {
    if ( /* is _step 0? */ _step == 0) {
      Navigator.pop(context);
    } else {
      _controller.previousPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
        
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(gradient: AppColors.onboardingBaseGradient),
            ),
          ),
          // layer 2: teal glow (solid shape + blur, like Figma's Layer blur)
                    // layer 2: teal glow (Figma: ellipse 560x340, x -85, y -210, layer blur 110)
            Positioned(
              // box is 110 bigger on every side, so the blur has room to fade
              top: -320,
              left: -195,
              width: 780,
              height: 560,
              child: ImageFiltered(
                // Figma blur 110 = sigma 55
                imageFilter: ImageFilter.blur(sigmaX: 55, sigmaY: 55),
                child: Container(
                  // pushes the oval 110 in from each side, back to 560x340
                  margin: EdgeInsets.all(110),
                  decoration: ShapeDecoration(
                    color: Color(0x732BB3A8),
                    shape: OvalBorder(),
                  ),
                ),
              ),
            ),
          // layer 3: your content           // layer 3: your content
          SafeArea(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Column(
                children: [
                  Row(
                    children: [
                      SensowellBackButton(onPressed: _back),
                      SizedBox(width: 16),
                      Expanded(
                        child: LinearProgressIndicator(
                          value: (_step + 1) / _steps.length,
                          color: AppColors.sand,
                          backgroundColor: AppColors.white.withValues(alpha: 0.12),
                          minHeight: 3,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ],
                  ),
                  Expanded(
                    child: PageView(
                      controller: _controller,
                      onPageChanged: (index) => setState(() => _step = index),
                      children: _steps,
                    ),
                  ),
                  SensowellButton(label: 'Continue', onPressed: _next),
                  SizedBox(height: 8),
                  if (_step == 0)
                    SensowellTextLink(
                      label: 'Read the full privacy policy',
                      onPressed: () {},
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
