import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:smart_inventory/models/Product.dart';
import 'package:smart_inventory/screens/product_details_screen/ProductDetailsPage.dart';
import 'package:smart_inventory/utils/color_palette.dart';
import 'dart:ui';

class ProductCard extends StatefulWidget {
  final Product? product;
  final String? docID;
  
  const ProductCard({Key? key, this.product, this.docID}) : super(key: key);

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard>
    with TickerProviderStateMixin {
  late AnimationController _hoverController;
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

  @override
  Widget build(BuildContext context) {
    if (widget.product == null) {
      return const SizedBox.shrink();
    }

    return MouseRegion(
      onEnter: (_) => _onHover(true),
      onExit: (_) => _onHover(false),
      child: GestureDetector(
        onTap: () {
          Navigator.of(context).push(
            PageRouteBuilder(
              pageBuilder: (context, animation, secondaryAnimation) {
                return ProductDetailsPage(
                  docID: widget.docID,
                  product: widget.product,
                );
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
          animation: _hoverController,
          builder: (context, child) {
            return Transform.scale(
              scale: _scaleAnimation.value,
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: ColorPalette.primary.withOpacity(0.15),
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
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            ColorPalette.surface,
                            Color(0xfff8f4ff),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: _isHovered
                              ? ColorPalette.primary.withOpacity(0.3)
                              : ColorPalette.outline.withOpacity(0.1),
                          width: _isHovered ? 2 : 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          // Product Image with Hero Animation
                          Hero(
                            tag: 'product_image_${widget.docID}',
                            child: Container(
                              width: 100,
                              height: 100,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: ColorPalette.shadow.withOpacity(0.1),
                                    blurRadius: 8,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(16),
                                child: widget.product!.image == null
                                    ? Container(
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight,
                                            colors: [
                                              ColorPalette.surfaceVariant,
                                              ColorPalette.surfaceVariant.withOpacity(0.7),
                                            ],
                                          ),
                                        ),
                                        child: Icon(
                                          Icons.inventory_2_rounded,
                                          size: 40,
                                          color: ColorPalette.onSurfaceVariant.withOpacity(0.6),
                                        ),
                                      )
                                    : CachedNetworkImage(
                                        fit: BoxFit.cover,
                                        imageUrl: widget.product!.image!,
                                        placeholder: (context, url) => Container(
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              begin: Alignment.topLeft,
                                              end: Alignment.bottomRight,
                                              colors: [
                                                ColorPalette.surfaceVariant,
                                                ColorPalette.surfaceVariant.withOpacity(0.7),
                                              ],
                                            ),
                                          ),
                                          child: const Center(
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                              color: ColorPalette.primary,
                                            ),
                                          ),
                                        ),
                                        errorWidget: (context, s, a) {
                                          return Container(
                                            decoration: BoxDecoration(
                                              gradient: LinearGradient(
                                                begin: Alignment.topLeft,
                                                end: Alignment.bottomRight,
                                                colors: [
                                                  ColorPalette.surfaceVariant,
                                                  ColorPalette.surfaceVariant.withOpacity(0.7),
                                                ],
                                              ),
                                            ),
                                            child: Icon(
                                              Icons.broken_image_rounded,
                                              size: 40,
                                              color: ColorPalette.onSurfaceVariant.withOpacity(0.6),
                                            ),
                                          );
                                        },
                                      ),
                              ),
                            ),
                          ),
                          
                          const SizedBox(width: 16),
                          
                          // Product Information
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Product Name
                                Text(
                                  widget.product!.name ?? 'Unnamed Product',
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: ColorPalette.onBackground,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                
                                const SizedBox(height: 8),
                                
                                // Location and Group Info
                                Row(
                                  children: [
                                    if (widget.product!.location != null) ...[
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: ColorPalette.info.withOpacity(0.1),
                                          borderRadius: BorderRadius.circular(8),
                                          border: Border.all(
                                            color: ColorPalette.info.withOpacity(0.3),
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(
                                              Icons.location_on_rounded,
                                              size: 12,
                                              color: ColorPalette.info,
                                            ),
                                            const SizedBox(width: 4),
                                            Text(
                                              widget.product!.location!,
                                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                                color: ColorPalette.info,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 11,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                    ],
                                    
                                    if (widget.product!.group != null)
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: ColorPalette.secondary.withOpacity(0.1),
                                          borderRadius: BorderRadius.circular(8),
                                          border: Border.all(
                                            color: ColorPalette.secondary.withOpacity(0.3),
                                          ),
                                        ),
                                        child: Text(
                                          widget.product!.group!,
                                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                            color: ColorPalette.secondary,
                                            fontWeight: FontWeight.w600,
                                            fontSize: 11,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                                
                                const SizedBox(height: 8),
                                
                                // Company
                                if (widget.product!.company != null)
                                  Text(
                                    'by ${widget.product!.company}',
                                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      color: ColorPalette.onSurfaceVariant,
                                      fontStyle: FontStyle.italic,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                
                                const SizedBox(height: 8),
                                
                                // Description
                                if (widget.product!.description != null)
                                  Text(
                                    widget.product!.description!,
                                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: ColorPalette.onSurfaceVariant.withOpacity(0.8),
                                      height: 1.3,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                              ],
                            ),
                          ),
                          
                          const SizedBox(width: 16),
                          
                          // Price and Quantity Section
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              // Price
                              if (widget.product!.cost != null)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        ColorPalette.success.withOpacity(0.1),
                                        ColorPalette.success.withOpacity(0.05),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: ColorPalette.success.withOpacity(0.2),
                                    ),
                                  ),
                                  child: Text(
                                    '₹${widget.product!.cost}',
                                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                      color: ColorPalette.success,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              
                              const SizedBox(height: 12),
                              
                              // Quantity
                              if (widget.product!.quantity != null)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: _getQuantityColor(widget.product!.quantity!).withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: _getQuantityColor(widget.product!.quantity!).withOpacity(0.3),
                                    ),
                                  ),
                                  child: Column(
                                    children: [
                                      Text(
                                        '${widget.product!.quantity}',
                                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                          color: _getQuantityColor(widget.product!.quantity!),
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        'Available',
                                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                          color: _getQuantityColor(widget.product!.quantity!),
                                          fontSize: 10,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              
                              const SizedBox(height: 12),
                              
                              // Status Indicator
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: _isHovered
                                      ? ColorPalette.primary.withOpacity(0.1)
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Icon(
                                  Icons.arrow_forward_ios_rounded,
                                  size: 16,
                                  color: _isHovered
                                      ? ColorPalette.primary
                                      : ColorPalette.onSurfaceVariant,
                                ),
                              ),
                            ],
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

  Color _getQuantityColor(int quantity) {
    if (quantity <= 10) {
      return ColorPalette.error;
    } else if (quantity <= 50) {
      return ColorPalette.warning;
    } else {
      return ColorPalette.success;
    }
  }
}