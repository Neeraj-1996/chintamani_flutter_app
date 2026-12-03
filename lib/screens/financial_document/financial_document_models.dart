import 'dart:typed_data';

enum FinancialDocSlot { bankStatement, salarySlip1, salarySlip2, salarySlip3 }

class PickedPdfInfo {
  const PickedPdfInfo({
    required this.name,
    required this.sizeInBytes,
    required this.bytes,
  });

  final String name;
  final int sizeInBytes;
  final Uint8List bytes;

  String get formattedSize {
    final mb = sizeInBytes / 1000000;
    if (mb >= 1) {
      return '${mb.toStringAsFixed(1)} MB';
    }
    final kb = (sizeInBytes / 1000).round();
    return '$kb KB';
  }
}
