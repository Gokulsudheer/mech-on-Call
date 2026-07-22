enum NotificationCategory { bookings, promotions, system }

class NotificationItem {
  const NotificationItem({
    required this.id,
    required this.title,
    required this.description,
    required this.time,
    required this.category,
    required this.iconKey,
    this.isRead = false,
  });

  final String id;
  final String title;
  final String description;
  final String time;
  final NotificationCategory category;
  final String iconKey;
  final bool isRead;

  NotificationItem copyWith({bool? isRead}) {
    return NotificationItem(
      id: id,
      title: title,
      description: description,
      time: time,
      category: category,
      iconKey: iconKey,
      isRead: isRead ?? this.isRead,
    );
  }

  static const List<NotificationItem> sampleNotifications = [
    NotificationItem(
      id: 'n1',
      title: 'Booking Confirmed',
      description: 'Your booking #BK-2048 for Roadside Assistance has been confirmed. Rajesh Kumar will be assigned shortly.',
      time: '2 min ago',
      category: NotificationCategory.bookings,
      iconKey: 'check_circle',
      isRead: false,
    ),
    NotificationItem(
      id: 'n2',
      title: 'Mechanic Assigned',
      description: 'Rajesh Kumar (Kumar Auto Works) has been assigned to your service request.',
      time: '5 min ago',
      category: NotificationCategory.bookings,
      iconKey: 'person_add',
      isRead: false,
    ),
    NotificationItem(
      id: 'n3',
      title: 'Mechanic Arriving',
      description: 'Your mechanic is on the way and will arrive in approximately 12 minutes.',
      time: '8 min ago',
      category: NotificationCategory.bookings,
      iconKey: 'directions_car',
      isRead: false,
    ),
    NotificationItem(
      id: 'n4',
      title: 'Service Completed',
      description: 'Your Roadside Assistance service has been completed successfully. Please rate your experience.',
      time: '1 hr ago',
      category: NotificationCategory.bookings,
      iconKey: 'task_alt',
      isRead: true,
    ),
    NotificationItem(
      id: 'n5',
      title: 'Payment Successful',
      description: 'Payment of ₹850 for booking #BK-2045 has been processed via UPI. Invoice available.',
      time: '2 hrs ago',
      category: NotificationCategory.bookings,
      iconKey: 'payment',
      isRead: true,
    ),
    NotificationItem(
      id: 'n6',
      title: 'Special Discount',
      description: 'Get 20% off on your next Battery Jumpstart service! Use code BATTERY20. Valid till Dec 31.',
      time: '3 hrs ago',
      category: NotificationCategory.promotions,
      iconKey: 'local_offer',
      isRead: false,
    ),
    NotificationItem(
      id: 'n7',
      title: 'Free Engine Checkup',
      description: 'Book any service this week and get a complimentary engine health checkup worth ₹500.',
      time: '5 hrs ago',
      category: NotificationCategory.promotions,
      iconKey: 'card_giftcard',
      isRead: true,
    ),
    NotificationItem(
      id: 'n8',
      title: 'App Update Available',
      description: 'Mechoncall v2.1 is now available. Includes bug fixes, performance improvements, and new booking features.',
      time: '1 day ago',
      category: NotificationCategory.system,
      iconKey: 'system_update',
      isRead: true,
    ),
    NotificationItem(
      id: 'n9',
      title: 'Welcome to Mechoncall',
      description: 'Welcome aboard! Explore roadside assistance, battery jumpstart, tyre fix, and more services near you.',
      time: '2 days ago',
      category: NotificationCategory.system,
      iconKey: 'waving_hand',
      isRead: true,
    ),
    NotificationItem(
      id: 'n10',
      title: 'Service Reminder',
      description: 'Your Hyundai Creta is due for general service. Last serviced 3 months ago. Book now to avoid issues.',
      time: '3 days ago',
      category: NotificationCategory.system,
      iconKey: 'notifications_active',
      isRead: true,
    ),
    NotificationItem(
      id: 'n11',
      title: 'Weekend Sale',
      description: 'Flat 30% off on Towing services this weekend. Book early to grab the deal. Limited slots available.',
      time: '4 days ago',
      category: NotificationCategory.promotions,
      iconKey: 'sell',
      isRead: true,
    ),
    NotificationItem(
      id: 'n12',
      title: 'Referral Bonus Credited',
      description: '₹100 credit has been added to your wallet for referring Anil. Keep referring to earn more!',
      time: '5 days ago',
      category: NotificationCategory.promotions,
      iconKey: 'account_balance_wallet',
      isRead: true,
    ),
  ];
}
