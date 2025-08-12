import 'package:flutter/material.dart';

class DropdownManager {
  static final DropdownManager _instance = DropdownManager._internal();

  factory DropdownManager() => _instance;

  DropdownManager._internal();

  OverlayEntry? _currentOverlay;

  void show(BuildContext context, OverlayEntry newOverlay) {
    _currentOverlay?.remove();
    _currentOverlay = newOverlay;
    Overlay.of(context).insert(newOverlay);
  }

  void remove() {
    _currentOverlay?.remove();
    _currentOverlay = null;
  }
}
