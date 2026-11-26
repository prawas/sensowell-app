import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sensowell_app/theme/app_colors.dart';

class PrivacyStep extends StatelessWidget {
  const PrivacyStep({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      // set crossAxisAlignment so the title and text sit on the left
      children: [
       SizedBox(height:24),
        // 1. Spacer() pushes the padlock down from the top
        // 2. Center with an Icon(Icons.lock) inside, size 160, sand colour
         Center(child:Image.asset(
          'assets/images/sensowell-padlock-spin.webp',
          height:400
         )),
        // 3. Spacer()
        SizedBox(height:24),
         // 4. Text: the title, manrope style
        Text(
          'Your nights stay yours',
          style : GoogleFonts.manrope(
            fontSize: 34,
            color:AppColors.white, 
            fontWeight: FontWeight.w700,
          )
        ),
       
        // 5. SizedBox, height 12
        SizedBox(height: 12),
        // 6. Text: the body, inter style
        Text(
          'All information about you or your sleep is stored locally and never shared.',
          style: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w300, 
            color: AppColors.white.withValues(alpha: 0.6)
          ),
        ),
      ],
    );
  }
}