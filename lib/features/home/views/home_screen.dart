import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../shared/models/mechanic_model.dart';
import '../../../shared/models/service_model.dart';
import '../../../shared/providers/user_provider.dart';
import '../../../shared/widgets/hero_banner.dart';
import '../../../shared/widgets/home_map_widget.dart';
import '../../../shared/widgets/home_search_bar.dart';
import '../../../shared/widgets/mechanic_card.dart';
import '../../../shared/widgets/service_card.dart';
import '../../../shared/widgets/tip_card.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> with TickerProviderStateMixin {
  late final AnimationController _fadeController;
  late final Animation<double> _fadeAnimation;

  late final AnimationController _slideController;
  late final Animation<Offset> _slideAnimation;

  static const _services = [
    ServiceModel(
      title: 'Roadside\nAssistance',
      icon: Icons.directions_car_filled_rounded,
      subtitle: 'Get help on road',
      color: Color(0xFF1A3A6B),
    ),
    ServiceModel(
      title: 'Flat Tyre',
      icon: Icons.car_repair_rounded,
      subtitle: 'Quick tyre fix',
      color: Color(0xFFE86C00),
    ),
    ServiceModel(
      title: 'Battery\nJumpstart',
      icon: Icons.battery_charging_full_rounded,
      subtitle: 'Dead battery help',
      color: Color(0xFF2E7D32),
    ),
    ServiceModel(
      title: 'Fuel\nDelivery',
      icon: Icons.local_gas_station_rounded,
      subtitle: 'Fuel at your door',
      color: Color(0xFFC62828),
    ),
    ServiceModel(
      title: 'Towing',
      icon: Icons.local_shipping_rounded,
      subtitle: 'Vehicle towing',
      color: Color(0xFF6A1B9A),
    ),
    ServiceModel(
      title: 'General\nService',
      icon: Icons.build_rounded,
      subtitle: 'Full car service',
      color: Color(0xFF00838F),
    ),
  ];

  static const _nearbyMechanics = [
    MechanicModel(
      name: 'Rajesh Kumar',
      rating: 4.8,
      distance: '1.2 km',
      isAvailable: true,
      specialty: 'Engine & Transmission',
      experience: '8 yrs exp',
      tags: ['Engine', 'Gearbox'],
      phone: '+91 98765 43210',
      garageName: 'Kumar Auto Works',
      address: 'MG Road, Thrissur, Kerala 680001',
      about: 'Experienced mechanic specializing in engine diagnostics and transmission repair. '
          'Working with all major car brands for over 8 years. '
          'Available 24/7 for emergency roadside assistance.',
      reviewCount: 124,
      skills: ['Engine Repair', 'Battery Jumpstart', 'General Service'],
    ),
    MechanicModel(
      name: 'Anil Motors',
      rating: 4.6,
      distance: '2.5 km',
      isAvailable: true,
      specialty: 'Battery & Electrical',
      experience: '5 yrs exp',
      tags: ['Battery', 'Wiring'],
      phone: '+91 98765 43211',
      garageName: 'Anil Electrical Garage',
      address: 'Round South, Thrissur, Kerala 680002',
      about: 'Expert in battery replacement, jumpstart services, and complete electrical system repairs. '
          'Fast response time with fully equipped service vehicle.',
      reviewCount: 89,
      skills: ['Battery Jumpstart', 'Electrical Repair', 'Wiring'],
    ),
    MechanicModel(
      name: 'Suresh Auto',
      rating: 4.5,
      distance: '3.1 km',
      isAvailable: false,
      specialty: 'Tyre & Wheel Alignment',
      experience: '10 yrs exp',
      tags: ['Tyres', 'Alignment'],
      phone: '+91 98765 43212',
      garageName: 'Suresh Tyre Center',
      address: 'Cherur Road, Thrissur, Kerala 680003',
      reviewCount: 67,
      skills: ['Tyre Repair', 'Wheel Alignment', 'Balancing'],
    ),
    MechanicModel(
      name: 'Devassy Garage',
      rating: 4.9,
      distance: '4.0 km',
      isAvailable: true,
      specialty: 'Full Body Repair',
      experience: '12 yrs exp',
      tags: ['Body Work', 'Paint'],
      phone: '+91 98765 43213',
      garageName: 'Devassy Body Works',
      address: 'Peechi Road, Thrissur, Kerala 680004',
      about: 'Premium body repair and painting services. Specialized in accident repair '
          'and denting work for all vehicle types. Insurance claim assistance available.',
      reviewCount: 156,
      skills: ['Body Repair', 'Painting', 'Denting'],
    ),
    MechanicModel(
      name: 'Kiran Workshop',
      rating: 4.3,
      distance: '5.2 km',
      isAvailable: true,
      specialty: 'AC & Cooling System',
      experience: '6 yrs exp',
      tags: ['AC', 'Radiator'],
      phone: '+91 98765 43214',
      garageName: 'Kiran AC Service',
      address: 'Kodungallur Road, Thrissur, Kerala 680005',
      about: 'Specialist in vehicle AC repair, gas charging, and cooling system maintenance. '
          'Quick turnaround with genuine spare parts.',
      reviewCount: 45,
      skills: ['AC Repair', 'Radiator Service', 'Gas Charging'],
    ),
  ];

  static const _topRatedMechanics = [
    MechanicModel(
      name: 'Pradeep Auto Works',
      rating: 4.9,
      distance: '0.8 km',
      isAvailable: true,
      specialty: 'Multi-brand Service',
      experience: '15 yrs exp',
      tags: ['All Brands', 'Diagnostics'],
      phone: '+91 98765 43215',
      garageName: 'Pradeep Multi-Brand Service',
      address: 'Chembukkav, Thrissur, Kerala 680006',
      about: 'Authorized multi-brand service center with latest diagnostic equipment. '
          'Serving all major car brands with OEM quality parts.',
      reviewCount: 203,
      skills: ['Engine Repair', 'Diagnostics', 'General Service', 'AC Repair'],
    ),
    MechanicModel(
      name: 'Mohan Car Care',
      rating: 4.9,
      distance: '1.5 km',
      isAvailable: true,
      specialty: 'Premium Car Service',
      experience: '20 yrs exp',
      tags: ['Premium', 'Luxury'],
      phone: '+91 98765 43216',
      garageName: 'Mohan Premium Car Care',
      address: 'Ayyanthole, Thrissur, Kerala 680003',
      about: 'Specialized in luxury and premium vehicle servicing. '
          '20 years of experience with BMW, Mercedes, Audi, and more.',
      reviewCount: 312,
      skills: ['Premium Service', 'Diagnostics', 'Body Repair'],
    ),
    MechanicModel(
      name: 'Arjun Motor Works',
      rating: 4.8,
      distance: '2.0 km',
      isAvailable: true,
      specialty: 'Suspension & Steering',
      experience: '9 yrs exp',
      tags: ['Suspension', 'Brakes'],
      phone: '+91 98765 43217',
      garageName: 'Arjun Suspension Center',
      address: 'Poothole, Thrissur, Kerala 680004',
      about: 'Expert in suspension, steering, and brake system repairs. '
          'Complete wheel alignment and balancing services.',
      reviewCount: 98,
      skills: ['Suspension Repair', 'Brake Service', 'Wheel Alignment'],
    ),
    MechanicModel(
      name: 'Ravi Auto Garage',
      rating: 4.8,
      distance: '3.5 km',
      isAvailable: true,
      specialty: 'Diesel & Petrol Engine',
      experience: '11 yrs exp',
      tags: ['Engine', 'Fuel System'],
      phone: '+91 98765 43218',
      garageName: 'Ravi Engine Works',
      address: 'Viyyur, Thrissur, Kerala 680005',
      about: 'Specialized in diesel and petrol engine overhaul. '
          'Fuel injection system repair and turbo service available.',
      reviewCount: 145,
      skills: ['Engine Repair', 'Fuel System', 'Turbo Service'],
    ),
    MechanicModel(
      name: 'Venu Car Mechanics',
      rating: 4.7,
      distance: '4.2 km',
      isAvailable: true,
      specialty: 'Quick Fix & Emergency',
      experience: '7 yrs exp',
      tags: ['Emergency', 'Quick Fix'],
      phone: '+91 98765 43219',
      garageName: 'Venu Emergency Service',
      address: 'Ollur, Thrissur, Kerala 680006',
      about: '24/7 emergency roadside assistance with quick response time. '
          'Fully equipped service vehicle for on-spot repairs.',
      reviewCount: 78,
      skills: ['Battery Jumpstart', 'Tyre Repair', 'General Service'],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    );

    _slideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.15),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic),
    );

    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isTablet = screenWidth > 600;
    final horizontalPadding = isTablet ? AppSpacing.xxxl : AppSpacing.base;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: AppSpacing.base),
                  _buildGreetingRow(),
                  const SizedBox(height: AppSpacing.base + 4),
                  HeroBanner(onRequestHelp: () {}),
                  const SizedBox(height: AppSpacing.base),
                  const HomeSearchBar(),
                  const SizedBox(height: AppSpacing.sm),
                  const HomeMapWidget(),
                  const SizedBox(height: AppSpacing.xl),
                  _buildSectionHeader('Quick Services', null),
                  const SizedBox(height: AppSpacing.sm),
                  _buildServiceGrid(screenWidth),
                  const SizedBox(height: AppSpacing.xl),
                  _buildSectionHeader('Nearby Mechanics', 'See All'),
                  const SizedBox(height: AppSpacing.sm),
                  _buildMechanicsList(),
                  const SizedBox(height: AppSpacing.xl),
                  _buildSectionHeader('Top Rated Mechanics', 'See All'),
                  const SizedBox(height: AppSpacing.sm),
                  _buildTopRatedList(),
                  const SizedBox(height: AppSpacing.xl),
                  const TipCard(
                    message:
                        'Keep tyre pressure checked every month for better mileage and safety.',
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGreetingRow() {
    final user = ref.watch(userProvider);

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _getGreeting(),
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.xxs),
              Text(
                user.name,
                style: AppTextStyles.headlineSmall.copyWith(
                  color: AppColors.onSurface,
                ),
              ),
            ],
          ),
        ),
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            GoRouter.of(context).push('/notifications');
          },
          child: _buildIconBadge(
            icon: Icons.notifications_outlined,
            badgeCount: 3,
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            GoRouter.of(context).push('/my-account');
          },
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColors.primary, Color(0xFF2A5298)],
              ),
              borderRadius: BorderRadius.circular(AppRadius.full),
            ),
            child: const Icon(
              Icons.person_rounded,
              color: AppColors.onPrimary,
              size: 24,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildIconBadge({required IconData icon, int badgeCount = 0}) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadius.full),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadow.withValues(alpha: 0.05),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Icon(
            icon,
            color: AppColors.onSurfaceVariant,
            size: 22,
          ),
        ),
        if (badgeCount > 0)
          Positioned(
            right: -2,
            top: -2,
            child: Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                color: AppColors.error,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.surface, width: 2),
              ),
              child: Center(
                child: Text(
                  badgeCount.toString(),
                  style: AppTextStyles.labelSmall.copyWith(
                    color: AppColors.onError,
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildSectionHeader(String title, String? actionText) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: AppTextStyles.titleMedium.copyWith(
            color: AppColors.onSurface,
            fontWeight: FontWeight.w700,
          ),
        ),
        if (actionText != null)
          TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              actionText,
              style: AppTextStyles.labelMedium.copyWith(
                color: AppColors.primary,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildServiceGrid(double screenWidth) {
    final isTablet = screenWidth > 600;
    final crossAxisCount = isTablet ? 3 : 2;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _services.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        mainAxisSpacing: AppSpacing.sm + 2,
        crossAxisSpacing: AppSpacing.sm + 2,
        childAspectRatio: isTablet ? 1.4 : 1.05,
      ),
      itemBuilder: (context, index) {
        return _AnimatedServiceCard(
          service: _services[index],
          index: index,
        );
      },
    );
  }

  Widget _buildMechanicsList() {
    return SizedBox(
      height: 230,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxs),
        itemCount: _nearbyMechanics.length,
        separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.sm + 2),
        itemBuilder: (context, index) {
          return MechanicCard(
            mechanic: _nearbyMechanics[index],
            onView: () {
              context.push('/mechanic-details', extra: _nearbyMechanics[index]);
            },
          );
        },
      ),
    );
  }

  Widget _buildTopRatedList() {
    return SizedBox(
      height: 230,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxs),
        itemCount: _topRatedMechanics.length,
        separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.sm + 2),
        itemBuilder: (context, index) {
          return MechanicCard(
            mechanic: _topRatedMechanics[index],
            onView: () {
              context.push('/mechanic-details', extra: _topRatedMechanics[index]);
            },
          );
        },
      ),
    );
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning,';
    if (hour < 17) return 'Good Afternoon,';
    return 'Good Evening,';
  }
}

class _AnimatedServiceCard extends StatefulWidget {
  const _AnimatedServiceCard({required this.service, required this.index});

  final ServiceModel service;
  final int index;

  @override
  State<_AnimatedServiceCard> createState() => _AnimatedServiceCardState();
}

class _AnimatedServiceCardState extends State<_AnimatedServiceCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) => _controller.reverse(),
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: ServiceCard(service: widget.service),
      ),
    );
  }
}
