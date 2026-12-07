class ProfileData {
  const ProfileData({
    required this.firstName,
    required this.lastName,
    required this.phoneNumber,
    required this.dateOfBirth,
    required this.officialEmail,
    required this.addressState,
    required this.addressCity,
    required this.localAddress,
    required this.pinCode,
    required this.panNumber,
    required this.aadhaarNumber,
    required this.profilePicture,
  });

  final String firstName;
  final String lastName;
  final String phoneNumber;
  final String dateOfBirth;
  final String officialEmail;
  final String addressState;
  final String addressCity;
  final String localAddress;
  final String pinCode;
  final String panNumber;
  final String aadhaarNumber;
  final String profilePicture;

  String get fullName =>
      [firstName, lastName].where((part) => part.isNotEmpty).join(' ');

  String get maskedPanNumber => _maskPan(panNumber);

  String get maskedAadhaarNumber => _maskAadhaar(aadhaarNumber);

  String get cityStatePin {
    final parts = [
      addressCity,
      addressState,
      if (pinCode.isNotEmpty) 'PIN $pinCode',
    ].where((part) => part.isNotEmpty);
    return parts.join(' • ');
  }

  factory ProfileData.fromJson(Map<String, dynamic> json) {
    String readString(String key) => json[key]?.toString().trim() ?? '';

    return ProfileData(
      firstName: readString('first_name'),
      lastName: readString('last_name'),
      phoneNumber: readString('phone_no'),
      dateOfBirth: readString('d_o_b'),
      officialEmail: readString('official_mail'),
      addressState: readString('address_state'),
      addressCity: readString('address_city'),
      localAddress: readString('local_address'),
      pinCode: readString('pin_code'),
      panNumber: readString('pan_card_no'),
      aadhaarNumber: readString('aadhar_card_no'),
      profilePicture: readString('profile_pic'),
    );
  }

  static String _maskPan(String value) {
    if (value.isEmpty) return 'Not provided';
    if (value.length == 1) return '•';
    final visiblePrefixLength = value.length > 5 ? 5 : 1;
    final maskedLength = value.length - visiblePrefixLength - 1;
    return '${value.substring(0, visiblePrefixLength)}'
        '${'•' * maskedLength}'
        '${value.substring(value.length - 1)}';
  }

  static String _maskAadhaar(String value) {
    final digits = value.replaceAll(RegExp(r'\D'), '');
    if (digits.isEmpty) return 'Not provided';
    if (digits.length <= 4) return digits;
    return '•••• •••• ${digits.substring(digits.length - 4)}';
  }
}
