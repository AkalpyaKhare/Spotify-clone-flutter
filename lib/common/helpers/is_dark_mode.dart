import 'package:material_ui/material_ui.dart';

extension DarkMode on BuildContext {
     bool get isDarkMode {
    return Theme.of(this).brightness == Brightness.dark;
  }
 }