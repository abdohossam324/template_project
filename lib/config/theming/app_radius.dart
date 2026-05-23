import 'package:flutter/material.dart';

class AppRadius {
  AppRadius._();

  // ================= SMALL =================
  static const BorderRadius xs = BorderRadius.all(
    Radius.circular(4),
  );

  static const BorderRadius sm = BorderRadius.all(
    Radius.circular(8),
  );

  // ================= MEDIUM =================
  static const BorderRadius md = BorderRadius.all(
    Radius.circular(12),
  );

  static const BorderRadius lg = BorderRadius.all(
    Radius.circular(16),
  );

  // ================= LARGE =================
  static const BorderRadius xl = BorderRadius.all(
    Radius.circular(24),
  );

  static const BorderRadius xxl = BorderRadius.all(
    Radius.circular(32),
  );

  // ================= FULL (PILLS) =================
  static const BorderRadius full = BorderRadius.all(
    Radius.circular(999),
  );
}
