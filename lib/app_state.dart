import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _ChurchLocation =
          latLngFromString(prefs.getString('ff_ChurchLocation')) ??
              _ChurchLocation;
    });
    _safeInit(() {
      _cartTotal = prefs.getDouble('ff_cartTotal') ?? _cartTotal;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  LatLng? _ChurchLocation = LatLng(-26.1023089, 27.7758535);
  LatLng? get ChurchLocation => _ChurchLocation;
  set ChurchLocation(LatLng? value) {
    _ChurchLocation = value;
    value != null
        ? prefs.setString('ff_ChurchLocation', value.serialize())
        : prefs.remove('ff_ChurchLocation');
  }

  int _verseCount = 0;
  int get verseCount => _verseCount;
  set verseCount(int value) {
    _verseCount = value;
  }

  double _cartTotal = 0.0;
  double get cartTotal => _cartTotal;
  set cartTotal(double value) {
    _cartTotal = value;
    prefs.setDouble('ff_cartTotal', value);
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
