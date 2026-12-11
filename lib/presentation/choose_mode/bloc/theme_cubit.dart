import 'package:material_ui/material_ui.dart';

class ThemeCubit extends ChangeNotifier {
  ThemeMode state = ThemeMode.system;

  void updateTheme(ThemeMode themeMode) {
    state = themeMode;
    notifyListeners();
  }

  static ThemeCubit of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<ThemeCubitScope>();
    assert(scope != null, 'ThemeCubitScope is missing above this context.');
    return scope!.notifier!;
  }
}

class ThemeCubitScope extends InheritedNotifier<ThemeCubit> {
  const ThemeCubitScope({
    super.key,
    required ThemeCubit notifier,
    required super.child,
  }) : super(notifier: notifier);
}
