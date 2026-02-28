import 'package:flutter/material.dart';
import '/backend/backend.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

enum AppRole {
  none,
  admin,
  driver,
  client,
}

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  AppRole _activeRole = AppRole.none;
  AppRole get activeRole => _activeRole;
  set activeRole(AppRole value) {
    _activeRole = value;
  }

  bool get isAdmin => _activeRole == AppRole.admin;
  bool get isDriver => _activeRole == AppRole.driver;
  bool get isClient => _activeRole == AppRole.client;

  void clearActiveRole() {
    _activeRole = AppRole.none;
  }

  bool _Scooter = false;
  bool get Scooter => _Scooter;
  set Scooter(bool value) {
    _Scooter = value;
  }

  bool _Car = false;
  bool get Car => _Car;
  set Car(bool value) {
    _Car = value;
  }

  bool _Family = false;
  bool get Family => _Family;
  set Family(bool value) {
    _Family = value;
  }

  bool _VIP = false;
  bool get VIP => _VIP;
  set VIP(bool value) {
    _VIP = value;
  }

  bool _AddTrip = false;
  bool get AddTrip => _AddTrip;
  set AddTrip(bool value) {
    _AddTrip = value;
  }

  bool _startTrip = false;
  bool get startTrip => _startTrip;
  set startTrip(bool value) {
    _startTrip = value;
  }

  List<String> _user = [];
  List<String> get user => _user;
  set user(List<String> value) {
    _user = value;
  }

  void addToUser(String value) {
    user.add(value);
  }

  void removeFromUser(String value) {
    user.remove(value);
  }

  void removeAtIndexFromUser(int index) {
    user.removeAt(index);
  }

  void updateUserAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    user[index] = updateFn(_user[index]);
  }

  void insertAtIndexInUser(int index, String value) {
    user.insert(index, value);
  }
}
