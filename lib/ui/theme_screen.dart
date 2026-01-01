import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:myapp/theme_provider.dart';

class ThemeScreen extends ConsumerWidget {
  const ThemeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeNotifier = ref.watch(themeNotifierProvider);
    final themeMode = themeNotifier.themeMode;

    return Scaffold(
      appBar: AppBar(title: const Text('Theme')),
      body: Center(
        child: ToggleButtons(
          onPressed: (int index) {
            if (index == 0) {
              ref.read(themeNotifierProvider).setLightMode();
            } else if (index == 1) {
              ref.read(themeNotifierProvider).setDarkMode();
            } else {
              ref.read(themeNotifierProvider).setSystemMode();
            }
          },
          isSelected: [
            themeMode == ThemeMode.light,
            themeMode == ThemeMode.dark,
            themeMode == ThemeMode.system,
          ],
          children: const <Widget>[
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text('Light'),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text('Dark'),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text('System'),
            ),
          ],
        ),
      ),
    );
  }
}
