import 'package:easy_localization/easy_localization.dart';

class Validator {
  // ================= Email =================
  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'email_required'.tr();
    }

    final emailRegex = RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$");

    if (!emailRegex.hasMatch(value.trim())) {
      return 'email_invalid'.tr();
    }

    return null;
  }

  // ================= Password =================
  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return 'password_required'.tr();
    }

    if (value.length < 8) {
      return 'password_min_length'.tr();
    }

    return null;
  }

  // ================= Strong Password =================
  static String? strongPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'password_required'.tr();
    }

    final regex = RegExp(
      r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&]).{8,}$',
    );

    if (!regex.hasMatch(value)) {
      return 'password_strong_required'.tr();
    }

    return null;
  }

  // ================= Username =================
  static String? username(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'username_required'.tr();
    }

    if (value.length < 3) {
      return 'username_min_length'.tr();
    }

    return null;
  }

  // ================= Phone =================
  static String? phone(String? value) {
    if (value == null || value.isEmpty) {
      return 'phone_required'.tr();
    }

    final regex = RegExp(r'^01[0-2,5]{1}[0-9]{8}$');

    if (!regex.hasMatch(value)) {
      return 'phone_invalid'.tr();
    }

    return null;
  }

  // ================= Confirm Password =================
  static String? confirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return 'confirm_password_required'.tr();
    }

    if (value != password) {
      return 'passwords_not_match'.tr();
    }

    return null;
  }

  // ================= Required Field =================
  static String? required(String? value, {String? fieldName}) {
    if (value == null || value.trim().isEmpty) {
      return 'field_required'.tr(args: [fieldName ?? 'field'.tr()]);
    }

    return null;
  }

  // ================= Min Length =================
  static String? minLength(String? value, int min) {
    if (value == null || value.isEmpty) {
      return 'field_required'.tr(args: ['Field']);
    }

    if (value.length < min) {
      return 'min_length'.tr(args: [min.toString()]);
    }

    return null;
  }

  // ================= Max Length =================
  static String? maxLength(String? value, int max) {
    if (value == null || value.isEmpty) {
      return null;
    }

    if (value.length > max) {
      return 'max_length'.tr(args: [max.toString()]);
    }

    return null;
  }

  // ================= Combined Validator =================
  static String? combine(List<String? Function()> validators) {
    for (var validator in validators) {
      final result = validator();
      if (result != null) return result;
    }
    return null;
  }
}
