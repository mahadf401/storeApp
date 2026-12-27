import '../../domain/entities/settings_entity.dart';
import '../../domain/repositories/settings_repository.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  bool _isDarkMode = false;

  @override
  Future<SettingsEntity> getSettings() async {
    // Simulate reading saved preference from disk
    await Future.delayed(const Duration(milliseconds: 200));
    return SettingsEntity(isDarkMode: _isDarkMode);
  }

  @override
  Future<SettingsEntity> toggleDarkMode(bool isDarkMode) async {
    _isDarkMode = isDarkMode;
    // Simulate writing updated preference to disk
    await Future.delayed(const Duration(milliseconds: 200));
    return SettingsEntity(isDarkMode: _isDarkMode);
  }
}