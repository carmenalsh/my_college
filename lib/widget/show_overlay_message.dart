import 'package:flutter/material.dart';
import 'package:my_college/widget/error_alert_box.dart';
import 'package:my_college/widget/ok_alert_box.dart';

enum AlertType { success, error }

void showOverlayMessage(
    BuildContext context, String title, String body, AlertType type,
    {
    VoidCallback? onTap,
  }) {
 
  final overlay = Overlay.of(context);
  final entry = OverlayEntry(
    builder: (context) => Positioned(
      top: 80,
      left: 16,
      right: 16,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap, 
           splashColor: Colors.white24,
          child: type == AlertType.error
              ? ErrorAlertBox(title: title, body: body)
              : OkAlertBox(title: title, body: body),
        ),
      ),
    ),
  );

  overlay.insert(entry);

  Future.delayed(const Duration(seconds: 5), () {
    entry.remove();
  });
}
