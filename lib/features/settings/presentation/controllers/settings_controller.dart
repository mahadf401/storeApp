import 'package:flutter/material.dart';
import '../../domain/repositories/settings_repository.dart';

class SettingsController extends ChangeNotifier {
  final SettingsRepository settingsRepository;

  SettingsController({required this.settingsRepository});

  bool _isDarkMode = false;
  bool get isDarkMode => _isDarkMode;

  Future<void> loadSettings() async {
    final settings = await settingsRepository.getSettings();
    _isDarkMode = settings.isDarkMode;
    notifyListeners();
  }

  Future<void> toggleDarkMode(bool value) async {
    // Update UI state immediately for responsive toggle feel
    _isDarkMode = value;
    print('--- DARK MODE TOGGLED: $_isDarkMode ---');
    notifyListeners();

    // Save choice to repository in background
    await settingsRepository.toggleDarkMode(value);
  }
}