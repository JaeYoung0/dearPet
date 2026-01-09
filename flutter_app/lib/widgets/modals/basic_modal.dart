import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/constants/app_styles.dart';

/// 기본 모달 다이얼로그
class BasicModal extends StatelessWidget {
  final String title;
  final String content;
  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;
  final String confirmText;
  final String cancelText;

  const BasicModal({
    super.key,
    required this.title,
    required this.content,
    this.onConfirm,
    this.onCancel,
    this.confirmText = '확인',
    this.cancelText = '취소',
  });

  /// GetX 다이얼로그로 모달 표시
  static Future<void> show({
    required String title,
    required String content,
    VoidCallback? onConfirm,
    VoidCallback? onCancel,
    String confirmText = '확인',
    String cancelText = '취소',
  }) {
    return Get.dialog(
      BasicModal(
        title: title,
        content: content,
        onConfirm: onConfirm,
        onCancel: onCancel,
        confirmText: confirmText,
        cancelText: cancelText,
      ),
      barrierDismissible: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppStyles.radiusMedium),
      ),
      title: Text(title),
      content: Text(content),
      actions: [
        if (onCancel != null)
          TextButton(
            onPressed: () {
              Get.back();
              onCancel?.call();
            },
            child: Text(cancelText),
          ),
        TextButton(
          onPressed: () {
            Get.back();
            onConfirm?.call();
          },
          child: Text(confirmText),
        ),
      ],
    );
  }
}
