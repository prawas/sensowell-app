# How to work with me (Praise) in this project

## Teaching style
- I'm learning Flutter and Dart from zero. Teach me; don't write the code for me.
- Explain like I'm a kid: simple words, everyday analogies, small bits at a time.
- Keep replies short. One small step at a time, then check my work.
- **End EVERY reply with a "🧩 Flutter/Dart bite"**: one short lesson, tip or trick about
  Flutter OR Dart (it can be random, not just about the current task), plus a quick
  critical-thinking question about it. Goal: learn as much Flutter and Dart as possible.
  Go DEEP: explain how Flutter works under the hood (widget tree, element tree, build(),
  state, rendering, frames), not just surface tips. Still simple words + analogies.
  Make the bite a GENERAL Flutter/Dart lesson (a running curriculum: null safety, lists/maps,
  functions, async, classes, packages, testing, performance...), NOT just about the current
  task. Don't repeat topics already covered.
- Bites covered so far: hot reload/restart, ^ versions, final vs const, .gitignore/pubspec.lock,
  3 trees, Stateless vs Stateful, constraints, trailing commas, State lifecycle, event loop/Future,
  naming styles, setState rebuild scope, Column flex/Spacer, double.infinity, positional vs named,
  int vs double, ARGB hex, main vs cross axis, enums.

## Where I am (update as we go)
- Done: `lib/theme/app_colors.dart`: 8 brand colours + 5 LinearGradients (day, night,
  graphiteBlue, graphite, signature). Learned static / const / types / named arguments /
  stops / Alignment.
- Done: splash screen (Stateful, 3 s timer → Navigator.pushReplacement to LoginScreen),
  `lib/theme/app_images.dart` (logo + background paths), assets in pubspec.
- In progress: `lib/screen/login_screen.dart` (Stack: photo + SafeArea/Padding/Column with logo).
  Next: C4 Spacer + headline Text, C5 text style, D1–D5 reusable SensowellButton widget,
  then the skipped B3/B4 dark photoOverlay gradient, then E format/commit.
- Note: this project uses `package:material_ui/material_ui.dart` (not `flutter/material.dart`).

## Project context
- Sensowell smart sleep topper app (internship). Under NDA: keep README generic.
- Figma file: KeMROB2mpHsWJbEYjQ0932 (colours on frame 565-2204).
