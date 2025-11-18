import 'package:flutter/foundation.dart';
// Note: In a real app, you would also import a service here
// to save and load these values using shared_preferences or a database.

class SettingsProvider extends ChangeNotifier {
  // Current state variables
  bool _enableAlerts = true;
  bool _receiveNewsletters = false;

  // --- Getters to access the state ---
  bool get enableAlerts => _enableAlerts;
  bool get receiveNewsletters => _receiveNewsletters;

  // --- Mutators (Setters) to update the state and notify listeners ---

  void setEnableAlerts(bool newValue) {
    if (_enableAlerts != newValue) {
      _enableAlerts = newValue;
      // In a real app: saveToLocalStorage('enableAlerts', newValue);
      notifyListeners();
    }
  }

  void setReceiveNewsletters(bool newValue) {
    if (_receiveNewsletters != newValue) {
      _receiveNewsletters = newValue;
      // In a real app: saveToLocalStorage('receiveNewsletters', newValue);
      notifyListeners();
    }
  }

  // Future method to load settings on startup (optional but recommended)
  // Future<void> loadInitialSettings() async {
  //   _enableAlerts = await loadFromLocalStorage('enableAlerts') ?? true;
  //   _receiveNewsletters = await loadFromLocalStorage('receiveNewsletters') ?? false;
  //   notifyListeners();
  // }
}
