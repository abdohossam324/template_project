import 'package:flutter/material.dart';

class LoadingDialog {
  static void show(BuildContext context, {String message = "Loading..."}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const _LoadingDialogContent(),
    );
  }

  static void hide(BuildContext context) {
    Navigator.pop(context);
  }
}

class _LoadingDialogContent extends StatelessWidget {
  const _LoadingDialogContent();

  @override
  Widget build(BuildContext context) {
    return const AlertDialog(
      content: Row(
        children: [
          CircularProgressIndicator(),
          SizedBox(width: 16),
          Expanded(child: Text("Please wait...")),
        ],
      ),
    );
  }
}
