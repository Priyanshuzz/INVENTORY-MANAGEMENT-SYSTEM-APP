import 'package:double_back_to_close_app/double_back_to_close_app.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_inventory/functions/confirm_dialog.dart';
import 'package:smart_inventory/screens/login_screen/LoginScreen.dart';
import 'package:smart_inventory/utils/color_palette.dart';
import 'package:smart_inventory/widgets/product_group_card.dart';
import 'package:animate_do/animate_do.dart';
import 'dart:ui';
import 'dart:convert';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  final TextEditingController _newProductGroup = TextEditingController();
  late AnimationController _fabController;
  late AnimationController _headerController;
  late Animation<double> _fabAnimation;
  late Animation<double> _headerAnimation;
  String _searchQuery = '';
  bool _isSearching = false;
  Map<String, dynamic> _userInfo = {};
  bool _isGuest = false;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _loadUserInfo();
    _headerController.forward();
    _fabController.forward();
  }

  Future<void> _loadUserInfo() async {
    final prefs = await SharedPreferences.getInstance();
    _isGuest = prefs.getBool('isGuest') ?? false;
    
    String? userInfoString;
    if (_isGuest) {
      userInfoString = prefs.getString('guestInfo');
    } else {
      userInfoString = prefs.getString('userInfo');
    }
    
    if (userInfoString != null && userInfoString.isNotEmpty) {
      try {
        setState(() {
          _userInfo = jsonDecode(userInfoString);
        });
      } catch (e) {
        // Handle JSON decode error
        setState(() {
          _userInfo = {};
        });
      }
    }
  }

  void _initializeAnimations() {
    _fabController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    
    _headerController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fabAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fabController,
      curve: Curves.elasticOut,
    ));

    _headerAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _headerController,
      curve: Curves.easeOutCubic,
    ));
  }

  @override
  void dispose() {
    _fabController.dispose();
    _headerController.dispose();
    _newProductGroup.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> productGroups = [
      {
        'name': 'Electronics',
        'type': 'Technology',
        'description': 'Electronic devices and components',
        'code': 'ELEC001',
        'itemCount': 45,
        'color': ColorPalette.primary,
      },
      {
        'name': 'Groceries',
        'type': 'Food & Beverage',
        'description': 'Food items and consumables',
        'code': 'GROC001',
        'itemCount': 123,
        'color': ColorPalette.secondary,
      },
      {
        'name': 'Clothing',
        'type': 'Fashion',
        'description': 'Apparel and accessories',
        'code': 'CLTH001',
        'itemCount': 78,
        'color': ColorPalette.tertiary,
      },
      {
        'name': 'Stationery',
        'type': 'Office Supplies',
        'description': 'Office and school supplies',
        'code': 'STAT001',
        'itemCount': 34,
        'color': ColorPalette.info,
      },
      {
        'name': 'Toys',
        'type': 'Entertainment',
        'description': 'Toys and games for children',
        'code': 'TOYS001',
        'itemCount': 67,
        'color': ColorPalette.warning,
      },
      {
        'name': 'Home Appliances',
        'type': 'Household',
        'description': 'Home and kitchen appliances',
        'code': 'HOME001',
        'itemCount': 23,
        'color': ColorPalette.success,
      },
    ];

    // Filter product groups based on search query
    final filteredGroups = productGroups
        .where((group) =>
            group['name'].toLowerCase().contains(_searchQuery.toLowerCase()) ||
            group['type'].toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();

    return Scaffold(
      extendBodyBehindAppBar: true,
      floatingActionButton: ScaleTransition(
        scale: _fabAnimation,
        child: FloatingActionButton.extended(
          onPressed: () => _showAddProductGroupDialog(),
          backgroundColor: ColorPalette.primary,
          foregroundColor: ColorPalette.onPrimary,
          elevation: 8,
          icon: const Icon(Icons.add_rounded),
          label: const Text(
            'Add Group',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
      ),
      body: DoubleBackToCloseApp(
        snackBar: SnackBar(
          content: const Text('Tap back again to leave'),
          backgroundColor: ColorPalette.primary,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Container(
          decoration: const BoxDecoration(
            gradient: ColorPalette.surfaceGradient,
          ),
          child: CustomScrollView(
            slivers: [
              // Modern App Bar
              SliverAppBar(
                expandedHeight: 180,
                floating: false,
                pinned: true,
                elevation: 0,
                backgroundColor: Colors.transparent,
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          ColorPalette.primary,
                          ColorPalette.primary.withOpacity(0.8),
                          ColorPalette.primaryContainer,
                        ],
                      ),
                    ),
                    child: SafeArea(
                      child: AnimatedBuilder(
                        animation: _headerAnimation,
                        child: Padding(
                          padding: const EdgeInsets.all(24.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 20),
                              FadeInLeft(
                                duration: const Duration(milliseconds: 800),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Smart Inventory',
                                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                        color: ColorPalette.onPrimary,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Manage your inventory efficiently',
                                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                        color: ColorPalette.onPrimary.withOpacity(0.8),
                                      ),
                                    ),
                                    if (_userInfo.isNotEmpty && _userInfo['role'] != null)
                                      Container(
                                        margin: const EdgeInsets.only(top: 4),
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: _isGuest 
                                              ? ColorPalette.warning.withOpacity(0.2)
                                              : ColorPalette.glassMorphism,
                                          borderRadius: BorderRadius.circular(12),
                                          border: Border.all(
                                            color: _isGuest 
                                                ? ColorPalette.warning.withOpacity(0.5)
                                                : ColorPalette.onPrimary.withOpacity(0.3),
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            if (_isGuest) ...[
                                              Icon(
                                                Icons.visibility,
                                                size: 12,
                                                color: ColorPalette.warning,
                                              ),
                                              const SizedBox(width: 4),
                                            ],
                                            Text(
                                              _userInfo['role'],
                                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                                color: _isGuest 
                                                    ? ColorPalette.warning
                                                    : ColorPalette.onPrimary,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        builder: (context, child) {
                          return FadeTransition(
                            opacity: _headerAnimation,
                            child: child,
                          );
                        },
                      ),
                    ),
                  ),
                ),
                actions: [
                  Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: ColorPalette.glassMorphism,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: ColorPalette.onPrimary.withOpacity(0.2),
                              ),
                            ),
                            child: Icon(
                              _isSearching ? Icons.close : Icons.search,
                              color: ColorPalette.onPrimary,
                              size: 20,
                            ),
                          ),
                          onPressed: () {
                            setState(() {
                              _isSearching = !_isSearching;
                              if (!_isSearching) {
                                _searchQuery = '';
                              }
                            });
                          },
                        ),
                        const SizedBox(width: 4),
                        IconButton(
                          icon: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: ColorPalette.glassMorphism,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: ColorPalette.onPrimary.withOpacity(0.2),
                              ),
                            ),
                            child: const Icon(
                              Icons.logout_rounded,
                              color: ColorPalette.onPrimary,
                              size: 20,
                            ),
                          ),
                          onPressed: () => _showLogoutDialog(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              
              // Search Bar (if searching)
              if (_isSearching)
                SliverToBoxAdapter(
                  child: FadeInDown(
                    duration: const Duration(milliseconds: 400),
                    child: Container(
                      margin: const EdgeInsets.all(16),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                          child: Container(
                            decoration: BoxDecoration(
                              color: ColorPalette.glassMorphism,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: ColorPalette.outline.withOpacity(0.2),
                              ),
                            ),
                            child: TextField(
                              autofocus: true,
                              decoration: InputDecoration(
                                hintText: 'Search product groups...',
                                prefixIcon: const Icon(Icons.search),
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.all(16),
                                hintStyle: TextStyle(
                                  color: ColorPalette.onSurfaceVariant.withOpacity(0.7),
                                ),
                              ),
                              onChanged: (value) {
                                setState(() {
                                  _searchQuery = value;
                                });
                              },
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              
              // Statistics Cards
              SliverToBoxAdapter(
                child: FadeInUp(
                  duration: const Duration(milliseconds: 600),
                  child: Container(
                    margin: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Expanded(
                          child: _buildStatCard(
                            'Total Groups',
                            '${filteredGroups.length}',
                            Icons.category_rounded,
                            ColorPalette.primary,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildStatCard(
                            'Total Items',
                            '${filteredGroups.fold<int>(0, (sum, group) => sum + (group['itemCount'] as int))}',
                            Icons.inventory_2_rounded,
                            ColorPalette.secondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              
              // Section Header
              SliverToBoxAdapter(
                child: FadeInLeft(
                  duration: const Duration(milliseconds: 800),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
                    child: Row(
                      children: [
                        Text(
                          'Product Groups',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: ColorPalette.onBackground,
                          ),
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: ColorPalette.primaryContainer,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '${filteredGroups.length} groups',
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: ColorPalette.onPrimaryContainer,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              
              // Product Groups Grid
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      return FadeInUp(
                        duration: Duration(milliseconds: 400 + (index * 100)),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          child: ProductGroupCard(
                            name: filteredGroups[index]['name'],
                            type: filteredGroups[index]['type'],
                            description: filteredGroups[index]['description'],
                            code: filteredGroups[index]['code'],
                            itemCount: filteredGroups[index]['itemCount'],
                            color: filteredGroups[index]['color'],
                          ),
                        ),
                      );
                    },
                    childCount: filteredGroups.length,
                  ),
                ),
              ),
              
              // Empty state
              if (filteredGroups.isEmpty)
                SliverFillRemaining(
                  child: FadeIn(
                    duration: const Duration(milliseconds: 600),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.search_off_rounded,
                            size: 80,
                            color: ColorPalette.onSurfaceVariant.withOpacity(0.5),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'No groups found',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: ColorPalette.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Try adjusting your search or add a new group',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: ColorPalette.onSurfaceVariant.withOpacity(0.7),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: ColorPalette.glassMorphism,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: color.withOpacity(0.2),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      icon,
                      color: color,
                      size: 20,
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    Icons.trending_up,
                    color: ColorPalette.success,
                    size: 16,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                value,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: ColorPalette.onBackground,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                title,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: ColorPalette.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showAddProductGroupDialog() {
    if (_isGuest) {
      _showGuestLimitationDialog(
        'Add Product Group',
        'Sign in to create and manage product groups.',
      );
      return;
    }
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: ColorPalette.cardGradient,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: ColorPalette.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.add_business_rounded,
                        color: ColorPalette.primary,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Add Product Group',
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'Create a new category for your products',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: ColorPalette.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                TextFormField(
                  controller: _newProductGroup,
                  autofocus: true,
                  decoration: InputDecoration(
                    labelText: 'Group Name',
                    hintText: 'Enter product group name',
                    prefixIcon: const Icon(Icons.category_outlined),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: ColorPalette.surfaceVariant.withOpacity(0.3),
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed: () {
                          _newProductGroup.clear();
                          Navigator.of(context).pop();
                        },
                        child: const Text('Cancel'),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          if (_newProductGroup.text.trim().isNotEmpty) {
                            // TODO: Implement add product group logic
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Group "${_newProductGroup.text}" added successfully!'),
                                backgroundColor: ColorPalette.success,
                                behavior: SnackBarBehavior.floating,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            );
                            _newProductGroup.clear();
                            Navigator.of(context).pop();
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ColorPalette.primary,
                          foregroundColor: ColorPalette.onPrimary,
                        ),
                        child: const Text('Add Group'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showGuestLimitationDialog(String feature, String message) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: ColorPalette.warning.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.lock_outline,
                  color: ColorPalette.warning,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Text('$feature Locked'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(message),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: ColorPalette.info.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: ColorPalette.info.withOpacity(0.3),
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.info_outline,
                      color: ColorPalette.info,
                      size: 16,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Guest mode allows you to explore the app with limited functionality.',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: ColorPalette.info,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Continue as Guest'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorPalette.primary,
                foregroundColor: ColorPalette.onPrimary,
              ),
              child: const Text('Sign In'),
            ),
          ],
        );
      },
    );
  }

  void _showLogoutDialog() {
    final String actionText = _isGuest ? 'Exit Guest Mode' : 'Logout';
    final String confirmText = _isGuest ? 'Exit' : 'Logout';
    final String messageText = _isGuest 
        ? 'Are you sure you want to exit guest mode? You will return to the login screen.'
        : 'Are you sure you want to logout? You will need to sign in again to access your inventory.';
    
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: ColorPalette.warning.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  _isGuest ? Icons.exit_to_app : Icons.logout_rounded,
                  color: ColorPalette.warning,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Text('Confirm $actionText'),
            ],
          ),
          content: Text(messageText),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                final prefs = await SharedPreferences.getInstance();
                await prefs.setBool('isLoggedIn', false);
                await prefs.setBool('isGuest', false);
                await prefs.remove('loggedInEmail');
                await prefs.remove('userInfo');
                await prefs.remove('guestInfo');
                
                if (mounted) {
                  Navigator.of(context).pop();
                  Navigator.of(context).pushReplacement(
                    PageRouteBuilder(
                      pageBuilder: (context, animation, secondaryAnimation) =>
                          LoginScreen(),
                      transitionsBuilder:
                          (context, animation, secondaryAnimation, child) {
                        return FadeTransition(
                          opacity: animation,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(-1.0, 0.0),
                              end: Offset.zero,
                            ).animate(animation),
                            child: child,
                          ),
                        );
                      },
                      transitionDuration: const Duration(milliseconds: 600),
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorPalette.warning,
                foregroundColor: ColorPalette.onError,
              ),
              child: Text(confirmText),
            ),
          ],
        );
      },
    );
  }
}
