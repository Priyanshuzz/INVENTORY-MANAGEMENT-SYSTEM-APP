import 'package:flutter/material.dart';
import 'package:smart_inventory/screens/product_group_screen/ProductGroupPage.dart';
import 'package:smart_inventory/utils/color_palette.dart';
import 'dart:ui';

class ProductGroupCard extends StatefulWidget {
  final String? name;
  final String? type;
  final String? description;
  final String? code;
  final String? imageUrl;
  final int? itemCount;
  final Color? color;

  const ProductGroupCard({
    Key? key,
    this.name,
    this.type,
    this.description,
    this.code,
    this.imageUrl,
    this.itemCount,
    this.color,
  }) : super(key: key);

  @override
  State<ProductGroupCard> createState() => _ProductGroupCardState();
}

class _ProductGroupCardState extends State<ProductGroupCard>
    with TickerProviderStateMixin {
  late AnimationController _hoverController;
  late AnimationController _tapController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _elevationAnimation;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
  }

  void _initializeAnimations() {
    _hoverController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    
    _tapController = AnimationController(
      duration: const Duration(milliseconds: 100),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.02,
    ).animate(CurvedAnimation(
      parent: _hoverController,
      curve: Curves.easeOut,
    ));

    _elevationAnimation = Tween<double>(
      begin: 3.0,
      end: 12.0,
    ).animate(CurvedAnimation(
      parent: _hoverController,
      curve: Curves.easeOut,
    ));
  }

  @override
  void dispose() {
    _hoverController.dispose();
    _tapController.dispose();
    super.dispose();
  }

  void _onHover(bool isHovered) {
    setState(() {
      _isHovered = isHovered;
    });
    
    if (isHovered) {
      _hoverController.forward();
    } else {
      _hoverController.reverse();
    }
  }

  void _onTapDown(TapDownDetails details) {
    _tapController.forward();
  }

  void _onTapUp(TapUpDetails details) {
    _tapController.reverse();
  }

  void _onTapCancel() {
    _tapController.reverse();
  }

  IconData _getIconForGroup(String? groupName) {
    switch (groupName?.toLowerCase()) {
      case 'electronics':
        return Icons.electrical_services_rounded;
      case 'groceries':
        return Icons.local_grocery_store_rounded;
      case 'clothing':
        return Icons.checkroom_rounded;
      case 'stationery':
        return Icons.edit_note_rounded;
      case 'toys':
        return Icons.toys_rounded;
      case 'home appliances':
        return Icons.home_rounded;
      case 'books':
        return Icons.menu_book_rounded;
      case 'sports equipment':
        return Icons.sports_basketball_rounded;
      default:
        return Icons.category_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final cardColor = widget.color ?? ColorPalette.primary;
    
    return MouseRegion(
      onEnter: (_) => _onHover(true),
      onExit: (_) => _onHover(false),
      child: GestureDetector(
        onTapDown: _onTapDown,
        onTapUp: _onTapUp,
        onTapCancel: _onTapCancel,
        onTap: () {
          Navigator.of(context).push(
            PageRouteBuilder(
              pageBuilder: (context, animation, secondaryAnimation) {
                return ProductGroupPage(name: widget.name);
              },
              transitionsBuilder:
                  (context, animation, secondaryAnimation, child) {
                return FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0.0, 0.3),
                      end: Offset.zero,
                    ).animate(animation),
                    child: child,
                  ),
                );
              },
              transitionDuration: const Duration(milliseconds: 400),
            ),
          );
        },
        child: AnimatedBuilder(
          animation: Listenable.merge([_hoverController, _tapController]),
          builder: (context, child) {
            return Transform.scale(
              scale: _scaleAnimation.value,
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: cardColor.withOpacity(0.3),
                      blurRadius: _elevationAnimation.value,
                      offset: Offset(0, _elevationAnimation.value / 2),
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(
                      sigmaX: _isHovered ? 15 : 10,
                      sigmaY: _isHovered ? 15 : 10,
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            ColorPalette.surface,
                            ColorPalette.surfaceVariant.withOpacity(0.8),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: _isHovered
                              ? cardColor.withOpacity(0.5)
                              : ColorPalette.outline.withOpacity(0.1),
                          width: _isHovered ? 2 : 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          // Icon Section with Hero Animation
                          Hero(
                            tag: 'group_icon_${widget.name}',
                            child: Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    cardColor,
                                    cardColor.withOpacity(0.8),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: cardColor.withOpacity(0.3),
                                    blurRadius: 8,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Icon(
                                _getIconForGroup(widget.name),
                                size: 36,
                                color: ColorPalette.onPrimary,
                              ),
                            ),
                          ),
                          
                          const SizedBox(width: 16),
                          
                          // Content Section
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Group Name
                                Text(
                                  widget.name ?? "No Name",
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: ColorPalette.onBackground,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                
                                const SizedBox(height: 4),
                                
                                // Type with Chip Design
                                if (widget.type != null)
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: cardColor.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                        color: cardColor.withOpacity(0.3),
                                      ),
                                    ),
                                    child: Text(
                                      widget.type!,
                                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                        color: cardColor,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                
                                const SizedBox(height: 8),
                                
                                // Description
                                if (widget.description != null)
                                  Text(
                                    widget.description!,
                                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      color: ColorPalette.onSurfaceVariant,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                
                                const SizedBox(height: 8),
                                
                                // Stats Row
                                Row(
                                  children: [
                                    // Item Count
                                    if (widget.itemCount != null) ...[
                                      Icon(
                                        Icons.inventory_2_outlined,
                                        size: 16,
                                        color: ColorPalette.onSurfaceVariant,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        '${widget.itemCount} items',
                                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                          color: ColorPalette.onSurfaceVariant,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                    
                                    const Spacer(),
                                    
                                    // Code
                                    if (widget.code != null)
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 6,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: ColorPalette.surfaceVariant.withOpacity(0.5),
                                          borderRadius: BorderRadius.circular(6),
                                        ),
                                        child: Text(
                                          widget.code!,
                                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                            color: ColorPalette.onSurfaceVariant,
                                            fontFamily: 'monospace',
                                            fontSize: 10,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          
                          // Arrow Icon with Animation
                          AnimatedRotation(
                            turns: _isHovered ? 0.1 : 0.0,
                            duration: const Duration(milliseconds: 200),
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: _isHovered
                                    ? cardColor.withOpacity(0.1)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(
                                Icons.arrow_forward_ios_rounded,
                                size: 16,
                                color: _isHovered
                                    ? cardColor
                                    : ColorPalette.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}