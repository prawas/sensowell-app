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
    final labelStyle = GoogleFonts.inter(fontSize: 16,fontWeight: FontWeight.w600);
    if (variant == SensowellButtonVariant.secondary) {
      return OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          minimumSize: Size.fromHeight(56),
          shape: StadiumBorder(),
          foregroundColor: AppColors.sand,
          backgroundColor: AppColors.white.withValues(alpha:0.06),
          side: BorderSide(color: AppColors.sand, width: 0.02),
          textStyle: labelStyle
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
        textStyle: labelStyle
      ),
      child: Text(label),
    );
  }
}
