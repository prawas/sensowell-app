import 'package:material_ui/material_ui.dart';
import 'package:sensowell_app/theme/app_text_styles.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sensowell_app/theme/app_colors.dart';

class SensowellTextField extends StatefulWidget {
  final String label;
  final String hint;
  final bool isPassword;
  final TextInputType keyboardType; // NEW: which keyboard

  const SensowellTextField({
    super.key,
    required this.label,
    required this.hint,
    this.isPassword = false,
    this.keyboardType = TextInputType.text, // NEW: default = normal keyboard
  });

  @override
  State<SensowellTextField> createState() => _SensowellTextFieldState();
}

class _SensowellTextFieldState extends State<SensowellTextField> {
  bool _hidden = true;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label, style: AppTextStyles.eyebrow),
        SizedBox(height: 8),
        TextFormField(
          keyboardType: widget.keyboardType,
                    onTapOutside: (event) => FocusManager.instance.primaryFocus?.unfocus(),
          obscureText: widget.isPassword && _hidden,
          style: GoogleFonts.inter(color: AppColors.white, fontSize: 15),
          decoration: InputDecoration(
            hintText: widget.hint,
            hintStyle: GoogleFonts.inter(
              color: AppColors.white.withValues(alpha: 0.4),
              fontSize: 15,
            ),
            filled: true,
            fillColor: AppColors.white.withValues(alpha: 0.06),

            suffixIcon: widget.isPassword
                ? IconButton(
                    icon: Icon(
                      _hidden ? Icons.visibility_off : Icons.visibility,
                    ),
                    color: AppColors.white.withValues(alpha: 0.6),
                    onPressed: () => setState(() => _hidden = !_hidden),
                  )
                : null,
            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(
                color: AppColors.white.withValues(alpha: 0.12),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(color: AppColors.sand),
            ),
          ),
        ),
      ],
    );
  }
}
