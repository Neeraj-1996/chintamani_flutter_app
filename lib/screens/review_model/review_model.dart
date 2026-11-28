import 'package:material_ui/material_ui.dart';

class ReviewReasonItem {
  const ReviewReasonItem({
    required this.id,
    required this.label,
    required this.icon,
    this.isOther = false,
  });

  final String id;
  final String label;
  final IconData icon;
  final bool isOther;

  factory ReviewReasonItem.fromJson(Map<String, dynamic> json) {
    final label = (json['reason'] ?? json['title'] ?? json['name'] ?? '')
        .toString()
        .trim();

    return ReviewReasonItem(
      id: (json['id'] ?? label).toString(),
      label: label,
      icon: _mapIconForReason(label),
      isOther: label.toLowerCase().contains('other'),
    );
  }

  static IconData _mapIconForReason(String label) {
    final lower = label.toLowerCase();
    if (lower.contains('difficult') || lower.contains('use')) {
      return Icons.touch_app_outlined;
    }
    if (lower.contains('long') ||
        lower.contains('time') ||
        lower.contains('slow')) {
      return Icons.hourglass_bottom_outlined;
    }
    if (lower.contains('technical') ||
        lower.contains('bug') ||
        lower.contains('error') ||
        lower.contains('working')) {
      return Icons.build_circle_outlined;
    }
    if (lower.contains('requirement') ||
        lower.contains('suitable') ||
        lower.contains('eligibility')) {
      return Icons.assignment_late_outlined;
    }
    if (lower.contains('alternative') ||
        lower.contains('better') ||
        lower.contains('offer')) {
      return Icons.compare_arrows_rounded;
    }
    if (lower.contains('interested') || lower.contains('not')) {
      return Icons.do_not_disturb_on_outlined;
    }
    return Icons.edit_note_rounded;
  }
}

class SubmitReviewPayload {
  const SubmitReviewPayload({
    required this.phone,
    required this.reason,
    required this.msg,
  });

  final String phone;
  final String reason;
  final String msg;

  Map<String, dynamic> toJson() => {
    'phone': phone,
    'reason': reason,
    'msg': msg,
  };
}
