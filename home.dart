import 'package:flutter/material.dart';
import 'mens.dart';
import 'womens.dart';
import 'girls.dart';
import 'boys.dart';
import 'babies.dart';
import 'theme_provider.dart';
import 'main.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late AnimationController _weatherAnimationController;
  late List<AnimationController> _categoryControllers;
  
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _weatherRotationAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _startAnimations();
  }

  void _initializeAnimations() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _weatherAnimationController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    ));

    _weatherRotationAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _weatherAnimationController,
      curve: Curves.linear,
    ));

    // Initialize category animations
    _categoryControllers = List.generate(5, (index) =>
        AnimationController(
          duration: Duration(milliseconds: 600 + (index * 100)),
          vsync: this,
        ));
  }

  void _startAnimations() {
    _animationController.forward();
    _weatherAnimationController.repeat();
    
    // Stagger category animations
    for (int i = 0; i < _categoryControllers.length; i++) {
      Future.delayed(Duration(milliseconds: 200 + (i * 100)), () {
        if (mounted) {
          _categoryControllers[i].forward();
        }
      });
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    _weatherAnimationController.dispose();
    for (var controller in _categoryControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F172A) : const Color(0xFFFAFAFA),
      body: SafeArea(
        child: SingleChildScrollView(
          child: AnimatedBuilder(
            animation: _fadeAnimation,
            builder: (context, child) {
              return Opacity(
                opacity: _fadeAnimation.value,
                child: SlideTransition(
                  position: _slideAnimation,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header Section
                      Container(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Outfit Matcher',
                                      style: theme.textTheme.headlineMedium?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: isDark ? Colors.white : const Color(0xFF1F2937),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Perfect outfits for any weather',
                                      style: theme.textTheme.bodyLarge?.copyWith(
                                        color: isDark ? Colors.grey[400] : const Color(0xFF6B7280),
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    // Theme Toggle Button
                                    Consumer<ThemeProvider>(
                                      builder: (context, themeProvider, child) {
                                        return GestureDetector(
                                          onTap: () => themeProvider.toggleTheme(),
                                          child: AnimatedContainer(
                                            duration: const Duration(milliseconds: 300),
                                            padding: const EdgeInsets.all(12),
                                            decoration: BoxDecoration(
                                              color: isDark 
                                                ? const Color(0xFF374151)
                                                : const Color(0xFF6366F1).withOpacity(0.1),
                                              borderRadius: BorderRadius.circular(12),
                                              border: Border.all(
                                                color: isDark 
                                                  ? const Color(0xFF4B5563)
                                                  : const Color(0xFF6366F1).withOpacity(0.2),
                                              ),
                                            ),
                                            child: AnimatedSwitcher(
                                              duration: const Duration(milliseconds: 300),
                                              child: Icon(
                                                isDark ? Icons.light_mode : Icons.dark_mode,
                                                key: ValueKey(isDark),
                                                color: isDark 
                                                  ? Colors.yellow[400]
                                                  : const Color(0xFF6366F1),
                                                size: 20,
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                    const SizedBox(width: 12),
                                    // Weather Icon
                                    AnimatedBuilder(
                                      animation: _weatherRotationAnimation,
                                      builder: (context, child) {
                                        return Transform.rotate(
                                          angle: _weatherRotationAnimation.value * 2 * 3.14159,
                                          child: Container(
                                            padding: const EdgeInsets.all(12),
                                            decoration: BoxDecoration(
                                              color: isDark 
                                                ? const Color(0xFF374151)
                                                : const Color(0xFF6366F1).withOpacity(0.1),
                                              borderRadius: BorderRadius.circular(12),
                                            ),
                                            child: Icon(
                                              Icons.wb_sunny_outlined,
                                              color: isDark 
                                                ? Colors.yellow[400]
                                                : const Color(0xFF6366F1),
                                              size: 20,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 32),
                            
                            // Weather Info Card with enhanced design
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(24),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: isDark 
                                    ? [
                                        const Color(0xFF4338CA),
                                        const Color(0xFF7C3AED),
                                      ]
                                    : [
                                        const Color(0xFF6366F1),
                                        const Color(0xFF8B5CF6),
                                      ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                borderRadius: BorderRadius.circular(24),
                                boxShadow: [
                                  BoxShadow(
                                    color: isDark 
                                      ? const Color(0xFF6366F1).withOpacity(0.2)
                                      : const Color(0xFF6366F1).withOpacity(0.3),
                                    blurRadius: 20,
                                    offset: const Offset(0, 10),
                                  ),
                                ],
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Text(
                                          'Today\'s Weather',
                                          style: TextStyle(
                                            color: Colors.white70,
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        const Text(
                                          '24°C',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 36,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const Text(
                                          'Sunny & Clear',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 16,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        const SizedBox(height: 12),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 12, 
                                            vertical: 6,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.white.withOpacity(0.2),
                                            borderRadius: BorderRadius.circular(20),
                                          ),
                                          child: const Text(
                                            'Perfect for light clothing',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const Icon(
                                    Icons.wb_sunny,
                                    color: Colors.white,
                                    size: 48,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      // Categories Section
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Category\'s',
                              style: theme.textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: isDark ? Colors.white : const Color(0xFF1F2937),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Find the perfect outfit for everyone',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: isDark ? Colors.grey[400] : const Color(0xFF6B7280),
                              ),
                            ),
                            const SizedBox(height: 24),
                            
                            // Category Grid with animations
                            GridView.count(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              crossAxisCount: 2,
                              crossAxisSpacing: 16,
                              mainAxisSpacing: 16,
                              childAspectRatio: 1.1,
                              children: [
                                _buildAnimatedCategoryCard(
                                  context, 
                                  "Men", 
                                  const MenScreen(),
                                  Icons.man,
                                  const Color(0xFF3B82F6),
                                  isDark ? const Color(0xFF1E3A8A) : const Color(0xFFEFF6FF),
                                  0,
                                  isDark,
                                ),
                                _buildAnimatedCategoryCard(
                                  context, 
                                  "Women", 
                                  const WomenScreen(),
                                  Icons.woman,
                                  const Color(0xFFEC4899),
                                  isDark ? const Color(0xFF9F1239) : const Color(0xFFFDF2F8),
                                  1,
                                  isDark,
                                ),
                                _buildAnimatedCategoryCard(
                                  context, 
                                  "Girls", 
                                  const GirlScreen(),
                                  Icons.girl,
                                  const Color(0xFF8B5CF6),
                                  isDark ? const Color(0xFF6B21A8) : const Color(0xFFF3E8FF),
                                  2,
                                  isDark,
                                ),
                                _buildAnimatedCategoryCard(
                                  context, 
                                  "Boys", 
                                  const BoyScreen(),
                                  Icons.boy,
                                  const Color(0xFF10B981),
                                  isDark ? const Color(0xFF065F46) : const Color(0xFFECFDF5),
                                  3,
                                  isDark,
                                ),
                              ],
                            ),
                            
                            const SizedBox(height: 16),
                            
                            // Babies Category - Full Width with animation
                            _buildAnimatedFullWidthCategoryCard(
                              context,
                              "Babies",
                              const BabiesScreen(),
                              Icons.child_care,
                              const Color(0xFFF59E0B),
                              isDark ? const Color(0xFF92400E) : const Color(0xFFFEF3C7),
                              4,
                              isDark,
                            ),
                            
                            const SizedBox(height: 32),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildAnimatedCategoryCard(
    BuildContext context, 
    String title, 
    Widget page,
    IconData icon,
    Color iconColor,
    Color backgroundColor,
    int index,
    bool isDark,
  ) {
    return AnimatedBuilder(
      animation: _categoryControllers[index],
      builder: (context, child) {
        return Transform.scale(
          scale: _categoryControllers[index].value,
          child: Transform.translate(
            offset: Offset(0, 50 * (1 - _categoryControllers[index].value)),
            child: Opacity(
              opacity: _categoryControllers[index].value,
              child: _buildCategoryCard(context, title, page, icon, iconColor, backgroundColor, isDark),
            ),
          ),
        );
      },
    );
  }

  Widget _buildAnimatedFullWidthCategoryCard(
    BuildContext context,
    String title,
    Widget page,
    IconData icon,
    Color iconColor,
    Color backgroundColor,
    int index,
    bool isDark,
  ) {
    return AnimatedBuilder(
      animation: _categoryControllers[index],
      builder: (context, child) {
        return Transform.scale(
          scale: _categoryControllers[index].value,
          child: Transform.translate(
            offset: Offset(0, 50 * (1 - _categoryControllers[index].value)),
            child: Opacity(
              opacity: _categoryControllers[index].value,
              child: _buildFullWidthCategoryCard(context, title, page, icon, iconColor, backgroundColor, isDark),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCategoryCard(
    BuildContext context, 
    String title, 
    Widget page,
    IconData icon,
    Color iconColor,
    Color backgroundColor,
    bool isDark,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) => page,
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              const begin = Offset(1.0, 0.0);
              const end = Offset.zero;
              const curve = Curves.easeInOutCubic;

              var tween = Tween(begin: begin, end: end).chain(
                CurveTween(curve: curve),
              );

              return SlideTransition(
                position: animation.drive(tween),
                child: FadeTransition(
                  opacity: animation,
                  child: child,
                ),
              );
            },
            transitionDuration: const Duration(milliseconds: 500),
          ),
        );
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: iconColor.withOpacity(0.2),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: iconColor.withOpacity(0.15),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                icon,
                color: iconColor,
                size: 32,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : const Color(0xFF1F2937),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Shop now',
              style: TextStyle(
                fontSize: 12,
                color: iconColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFullWidthCategoryCard(
    BuildContext context,
    String title,
    Widget page,
    IconData icon,
    Color iconColor,
    Color backgroundColor,
    bool isDark,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) => page,
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              const begin = Offset(1.0, 0.0);
              const end = Offset.zero;
              const curve = Curves.easeInOutCubic;

              var tween = Tween(begin: begin, end: end).chain(
                CurveTween(curve: curve),
              );

              return SlideTransition(
                position: animation.drive(tween),
                child: FadeTransition(
                  opacity: animation,
                  child: child,
                ),
              );
            },
            transitionDuration: const Duration(milliseconds: 500),
          ),
        );
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: iconColor.withOpacity(0.2),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: iconColor.withOpacity(0.15),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                icon,
                color: iconColor,
                size: 28,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : const Color(0xFF1F2937),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Cute outfits for little ones',
                    style: TextStyle(
                      fontSize: 14,
                      color: iconColor.withOpacity(0.8),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: iconColor,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}