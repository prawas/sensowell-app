import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sensowell_app/theme/app_colors.dart';

enum SensowellButtonVariant { primary, secondary }

class SensowellButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final SensowellButtonVariant variant;
  const SensowellButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = SensowellButtonVariant.primary,
  });

  @override
  Widget build(BuildContext context) {
    final labelStyle = GoogleFonts.inter(
      fontSize: 16,
      fontWeight: FontWeight.w600,
    );
    if (variant == SensowellButtonVariant.secondary) {
      return OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          minimumSize: Size.fromHeight(56),
          shape: StadiumBorder(),
          foregroundColor: AppColors.sand,
          backgroundColor: AppColors.white.withValues(alpha: 0.06),
          side: BorderSide(color: AppColors.sand, width: 0.02),
          textStyle: labelStyle,
        ),
        child: Text(label),
      );
    }

    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        minimumSize: Size.fromHeight(56),
        shape: StadiumBorder(),
        backgroundColor: AppColors.sand,
        foregroundColor: AppColors.graphite,
        textStyle: labelStyle,
      ),
      child: Text(label),
    );
  }
}
// back button container 
class SensowellBackButton extends StatelessWidget {
  final VoidCallback? onPressed;   // optional: custom action

  const SensowellBackButton({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed ?? () => Navigator.pop(context),
      icon: Icon(Icons.chevron_left),
      style: IconButton.styleFrom(
        foregroundColor: AppColors.white,
        backgroundColor: AppColors.white.withValues(alpha: 0.1),
        fixedSize: Size(40, 40),
      ),
    );
  }
}

// text link: 'Forgot password?', 'Create an account', 'Back to log in'
class SensowellTextLink extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;

  const SensowellTextLink({super.key, required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(foregroundColor: AppColors.white),
      child: Text(label, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500)),
    );
  }
}