class UserModel {
  final String fullName;
  final String phone;
  final double balance;
  final String pin;
  final bool isVerified;
  final String profileImage;

  UserModel({
    required this.fullName,
    required this.phone,
    required this.balance,
    required this.pin,
    this.isVerified = true,
    this.profileImage = '',
  });

  UserModel copyWith({
    String? fullName,
    String? phone,
    double? balance,
    String? pin,
    bool? isVerified,
  }) {
    return UserModel(
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      balance: balance ?? this.balance,
      pin: pin ?? this.pin,
      isVerified: isVerified ?? this.isVerified,
    );
  }
}