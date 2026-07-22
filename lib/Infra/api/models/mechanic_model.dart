class MechanicModel {
  const MechanicModel({
    required this.name,
    required this.rating,
    required this.distance,
    required this.isAvailable,
    this.specialty,
    this.experience,
    this.tags = const [],
    this.photoUrl,
    this.phone = '+91 98765 43210',
    this.garageName,
    this.address,
    this.about,
    this.reviewCount = 0,
    this.skills = const [],
  });

  final String name;
  final double rating;
  final String distance;
  final bool isAvailable;
  final String? specialty;
  final String? experience;
  final List<String> tags;
  final String? photoUrl;
  final String phone;
  final String? garageName;
  final String? address;
  final String? about;
  final int reviewCount;
  final List<String> skills;
}
