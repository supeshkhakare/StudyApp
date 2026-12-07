import 'package:flutter/material.dart';

import '../../data/models/user_profile_model.dart';

class ProfileProvider extends ChangeNotifier {
  UserProfileModel? _userProfile;

  UserProfileModel? get userProfile => _userProfile;

  void setUserProfile(UserProfileModel profile) {
    _userProfile = profile;
    notifyListeners();
  }

  void updateProfile(UserProfileModel updatedProfile) {
    _userProfile = updatedProfile;
    notifyListeners();
  }

  void updateName(String newName) {
    if (_userProfile != null) {
      _userProfile = _userProfile!.copyWith(name: newName);
      notifyListeners();
    }
  }

  void updateEmail(String newEmail) {
    if (_userProfile != null) {
      _userProfile = _userProfile!.copyWith(email: newEmail);
      notifyListeners();
    }
  }
}
