class UserModel {
  const UserModel({
    required this.name,
    required this.email,
    required this.phone,
    this.gender = 'Not specified',
    this.dateOfBirth = '',
    this.memberSince = 'Jan 2024',
    this.hasProfilePicture = false,
  });

  final String name;
  final String email;
  final String phone;
  final String gender;
  final String dateOfBirth;
  final String memberSince;
  final bool hasProfilePicture;

  UserModel copyWith({
    String? name,
    String? email,
    String? phone,
    String? gender,
    String? dateOfBirth,
    String? memberSince,
    bool? hasProfilePicture,
  }) {
    return UserModel(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      gender: gender ?? this.gender,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      memberSince: memberSince ?? this.memberSince,
      hasProfilePicture: hasProfilePicture ?? this.hasProfilePicture,
    );
  }
}
