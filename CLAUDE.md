# How to work with me (Praise) in this project

## Teaching style
- I'm learning Flutter and Dart from zero. Teach me; don't write the code for me.
- Explain literally and clearly (no football analogies; I said they confuse me). Simple words,
  real terms, line-by-line. Small bits at a time.
- Keep replies short. One small step at a time, then check my work.
- Be concise and straight to the point. Use simple grammar and short sentences. No long intros.
- Always show: before/after or a structure, numbered steps with "Done when". In code skeletons,
  use real `// comments` only (I paste skeletons; arrows/notes break the code). Put all values
  I need in ONE message so I don't have to scroll back.
- **Lessons (🧩 bites) are NOT every reply anymore.** Give one only when (a) I seem stuck or keep
  asking the same kind of question, or (b) there's a natural moment to branch into the next
  lesson. Follow the course below IN ORDER, starting from the first unchecked item. Go deep
  (how it works under the hood) but simple. Mark items [x] here when taught.

## Flutter & Dart course (structured; [x] = taught)
Module 1, Dart basics
- [x] var / final / const, int vs double, naming styles, positional vs named args
- [ ] 1.1 Types: String, bool, num, dynamic vs var vs explicit (dynamic was touched once)
- [ ] 1.2 Null safety: ?, !, ??, ??=, ?. , late, required
- [ ] 1.3 Strings: interpolation $x / ${}, escapes, multi-line, common methods
- [ ] 1.4 Operators & control flow: if/else, ternary, for, for-in, while, switch statements
- [ ] 1.5 Collections: List, Map, Set, methods (map/where/fold), collection if/for, spread (if/spread touched)
- [x] 1.6 Functions: anonymous, arrow =>, functions as values / VoidCallback
- [ ] 1.6b Functions: optional & default params, return types, closures
- [ ] 1.7 Classes: constructors, initializer lists, getters/setters, extends/super, abstract,
      interfaces, mixins, extension methods ([x] named constructors, static, private _)
- [x] 1.8 Enums, switch expressions, == vs identical
- [ ] 1.8b Enhanced enums, records, patterns
- [ ] 1.9 Async: Future ([x] event loop), async/await, try/catch, Stream
- [ ] 1.10 Errors: exceptions, try/catch/finally ([x] assert, static vs runtime errors)
- [x] 1.11 Imports: dart: vs package:, `as`
Module 2, Flutter fundamentals
- [x] Widgets & 3 trees, BuildContext, Stateless vs Stateful, State lifecycle, canUpdate
- [x] Layout: constraints, Column/Row axes, Spacer/flex, Stack, double.infinity
- [ ] Layout 2: Expanded/Flexible, Row overflow, ListView & scrolling, MediaQuery, responsive
- [x] Styling: Theme/InheritedWidget, ButtonStyle & WidgetStateProperty, Opacity vs alpha
- [ ] Styling 2: ThemeData app-wide (text, buttons), dark mode
- [x] Navigation basics: push / pop / pushReplacement
- [ ] Navigation 2: passing data to a page, returning a result, named routes / go_router
- [x] Assets & fonts, hot reload/restart/full restart, pubspec ^ versions, .gitignore
Module 3, Interaction & state
- [ ] TextField, TextEditingController + dispose, Form validation (needed for sign in/up!)
- [ ] setState deep-dive ([x] rebuild scope), lifting state up
- [ ] State management: Provider / Riverpod
Module 4, Data: HTTP + JSON + models, FutureBuilder/StreamBuilder, local storage
Module 5, Device: Bluetooth (topper), permissions, notifications
Module 6, Quality: debugging & DevTools ([x] isolation/loud-value trick), unit & widget tests,
  performance, folder architecture
Module 7, Shipping: app icon, splash, release builds, store basics

## Where I am (update as we go)
- Done: `lib/theme/app_colors.dart`: 8 brand colours + 5 LinearGradients (day, night,
  graphiteBlue, graphite, signature). Learned static / const / types / named arguments /
  stops / Alignment.
- Done: splash screen (Stateful, 3 s timer → Navigator.pushReplacement to LoginScreen),
  `lib/theme/app_images.dart` (logo + background paths), assets in pubspec.
- Done: `lib/screen/login_screen.dart` (photo + private `_photoOverlay` 3-stop gradient +
  logo, headline, 2 buttons that `Navigator.push` to SignUpScreen / SignInScreen).
- Done: `lib/widgets/sensowell_buttons.dart` (SensowellButton: label, onPressed, variant enum
  primary = sand FilledButton, secondary = OutlinedButton 6% white glass; pill 56 high).
  Background blur skipped for now (would need ClipRRect + BackdropFilter + dart:ui).
- Placeholder: sign_in_screen.dart / sign_up_screen.dart (Scaffold + AppBar + Text).
- Next: style the placeholder pages, then build sign-in/up forms; commit; README.
- Known issue: twice my changes didn't show until a full restart; check how I run the app.
- Note: this project uses `package:material_ui/material_ui.dart` (not `flutter/material.dart`).

## Project context
- Sensowell smart sleep topper app (internship). Under NDA: keep README generic.
- Figma file: KeMROB2mpHsWJbEYjQ0932 (colours on frame 565-2204).
