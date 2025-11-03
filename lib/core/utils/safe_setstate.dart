import 'package:flutter/material.dart';

extension SafeSetState on State {
  void safeSetState(VoidCallback fn) {
    if (mounted) {
      setState(fn);
    }
  }
}
