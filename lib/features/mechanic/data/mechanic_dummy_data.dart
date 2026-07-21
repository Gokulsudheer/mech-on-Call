class ReviewData {
  const ReviewData({
    required this.name,
    required this.rating,
    required this.review,
    required this.date,
    this.avatarInitial,
  });

  final String name;
  final double rating;
  final String review;
  final String date;
  final String? avatarInitial;
}

class ServiceCharge {
  const ServiceCharge({
    required this.name,
    required this.price,
    this.description,
  });

  final String name;
  final String price;
  final String? description;
}

class MechanicDummyData {
  MechanicDummyData._();

  static const skills = [
    'Engine Repair',
    'Battery Jumpstart',
    'Tyre Repair',
    'Fuel Delivery',
    'Brake Service',
    'General Service',
  ];

  static const serviceCharges = [
    ServiceCharge(name: 'Inspection', price: '₹99', description: 'Full vehicle check'),
    ServiceCharge(name: 'Battery', price: '₹199', description: 'Jumpstart & replacement'),
    ServiceCharge(name: 'Tyre', price: '₹149', description: 'Repair & alignment'),
    ServiceCharge(name: 'General', price: '₹299', description: 'Complete service'),
  ];

  static const reviews = [
    ReviewData(
      name: 'Arun Menon',
      rating: 5.0,
      review: 'Excellent service! The mechanic arrived within 15 minutes and fixed my battery issue quickly. Highly recommended.',
      date: '2 days ago',
      avatarInitial: 'AM',
    ),
    ReviewData(
      name: 'Priya Nair',
      rating: 4.5,
      review: 'Very professional and knowledgeable. Fixed the flat tyre in no time. Fair pricing too.',
      date: '1 week ago',
      avatarInitial: 'PN',
    ),
    ReviewData(
      name: 'Rahul Sharma',
      rating: 5.0,
      review: 'Best roadside assistance I have ever used. The mechanic was courteous and did a thorough job.',
      date: '2 weeks ago',
      avatarInitial: 'RS',
    ),
    ReviewData(
      name: 'Deepa Krishna',
      rating: 4.0,
      review: 'Good service overall. Took a bit longer than expected but the work quality was great.',
      date: '3 weeks ago',
      avatarInitial: 'DK',
    ),
    ReviewData(
      name: 'Vishnu Prasad',
      rating: 4.5,
      review: 'Quick response time and the mechanic knew exactly what to do. Saved me from being stranded.',
      date: '1 month ago',
      avatarInitial: 'VP',
    ),
  ];
}
