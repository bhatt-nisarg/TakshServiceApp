import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/features/home/controllers/thirty_minute_delivery_controller.dart';
import 'package:sixam_mart/features/home/domain/models/thirty_minute_delivery_models.dart';
import 'package:sixam_mart/helper/route_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/common/widgets/custom_image.dart';
import 'package:sixam_mart/common/widgets/custom_ink_well.dart';

class ThirtyMinuteDeliveryView extends StatelessWidget {
  final ThirtyMinuteDeliveryController controller;
  const ThirtyMinuteDeliveryView({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final addressText = controller.selectedAddress?.address ?? 'Select a drop location';
    final secondaryText = controller.selectedAddress == null
        ? 'Tap the pin icon to choose where we should deliver.'
        : 'Delivering to $addressText';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '30-Min Delivery',
                    style: robotoBold.copyWith(fontSize: Dimensions.fontSizeOverLarge),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    secondaryText,
                    style: robotoRegular.copyWith(
                      color: Theme.of(context).hintColor,
                      fontSize: Dimensions.fontSizeSmall,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () => Get.toNamed(RouteHelper.getThirtyMinuteAddressRoute()),
              icon: Icon(Icons.location_on_outlined, color: Theme.of(context).primaryColor),
            ),
          ],
        ),
        const SizedBox(height: Dimensions.paddingSizeLarge),
        if (controller.activeOrder != null) ...[
          ThirtyMinuteActiveOrderCard(
            order: controller.activeOrder!,
            timelineLabels: controller.timelineLabels,
            onTrack: (order) => _openTrackingBottomSheet(context, controller, order),
            onCancel: controller.cancelActiveOrder,
          ),
          const SizedBox(height: Dimensions.paddingSizeLarge),
        ],
        // Show items in grid format similar to home screen
        ThirtyMinuteItemsGrid(
          items: controller.items,
          onOrderNow: controller.placeDemoOrder,
        ),
      ],
    );
  }

  void _openTrackingBottomSheet(
    BuildContext context,
    ThirtyMinuteDeliveryController controller,
    ThirtyMinuteOrderModel order,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ThirtyMinuteTrackingSheet(
        order: order,
        timelineLabels: controller.timelineLabels,
        onCancel: controller.cancelActiveOrder,
      ),
    );
  }
}

class ThirtyMinuteItemsGrid extends StatelessWidget {
  final List<ThirtyMinuteItemModel> items;
  final Function(ThirtyMinuteItemModel) onOrderNow;
  const ThirtyMinuteItemsGrid({
    super.key,
    required this.items,
    required this.onOrderNow,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
          child: Text(
            'Ready in 30 minutes',
            style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge),
          ),
        ),
        const SizedBox(height: Dimensions.paddingSizeDefault),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: Dimensions.paddingSizeSmall,
            mainAxisSpacing: Dimensions.paddingSizeSmall,
            childAspectRatio: 0.56,
          ),
          itemCount: items.length,
          itemBuilder: (context, index) {
            return ThirtyMinuteItemCard(
              item: items[index],
              onOrderNow: () => onOrderNow(items[index]),
            );
          },
        ),
      ],
    );
  }
}

class ThirtyMinuteItemCard extends StatelessWidget {
  final ThirtyMinuteItemModel item;
  final VoidCallback onOrderNow;
  const ThirtyMinuteItemCard({
    super.key,
    required this.item,
    required this.onOrderNow,
  });

  @override
  Widget build(BuildContext context) {
    final cardColor = Theme.of(context).cardColor;
    // Demo values for rating and discount
    final double rating = 5.0; // All items have 5 stars for demo
    final int ratingCount = _getRatingCount(item.id);
    final bool hasDiscount = item.id % 2 == 0; // Show discount for even IDs
    final double originalPrice = hasDiscount ? item.price * 1.25 : item.price;
    final double discountPercent = hasDiscount ? ((originalPrice - item.price) / originalPrice * 100) : 0;
    final String packSize = _getPackSize(item);
    final String deliveryTime = _extractDeliveryTime(item.etaLabel);

    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 0),
          ),
        ],
      ),
      child: CustomInkWell(
        onTap: () {
          Get.toNamed(RouteHelper.getThirtyMinuteItemDetailsRoute(item));
        },
        radius: Dimensions.radiusDefault,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image section with tags and heart
            Expanded(
              flex: 7,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(Dimensions.radiusDefault),
                      topRight: Radius.circular(Dimensions.radiusDefault),
                    ),
                    child: _buildItemImage(context),
                  ),
                  // "30 Min Delivery" tag at top-left
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: Dimensions.paddingSizeSmall,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.lightBlue.shade300,
                        borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                      ),
                      child: Text(
                        '30 Min',
                        style: robotoMedium.copyWith(
                          color: Colors.white,
                          fontSize: Dimensions.fontSizeExtraSmall,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  // Heart icon at top-right
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.favorite_border,
                        size: 18,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ),
                  // Green ADD button at bottom of image
                  Positioned(
                    bottom: -10,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: InkWell(
                        onTap: () {
                          Get.toNamed(RouteHelper.getThirtyMinuteItemDetailsRoute(item));
                        },
                        child: Container(
                          width: 65,
                          height: 30,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(112),
                            color: Colors.green,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.green.withOpacity(0.3),
                                spreadRadius: 1,
                                blurRadius: 5,
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
                          child: Center(
                            child: Text(
                              'ADD',
                              style: robotoBold.copyWith(
                                color: Colors.white,
                                fontSize: Dimensions.fontSizeSmall,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Product details section
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.only(
                  left: Dimensions.paddingSizeSmall,
                  right: Dimensions.paddingSizeSmall,
                  top: 6,
                  bottom: 2,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Green checkmark with weight
                    Row(
                      children: [
                        Container(
                          width: 14,
                          height: 14,
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.circular(2),
                          ),
                          child: const Icon(
                            Icons.check,
                            color: Colors.white,
                            size: 10,
                          ),
                        ),
                        const SizedBox(width: 3),
                        Flexible(
                          child: Text(
                            packSize,
                            style: robotoRegular.copyWith(
                              fontSize: Dimensions.fontSizeExtraSmall,
                              color: Theme.of(context).textTheme.bodyLarge?.color,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    // Product name
                    Text(
                      item.name,
                      style: robotoBold.copyWith(fontSize: Dimensions.fontSizeExtraSmall),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    // Star ratings
                    Row(
                      children: [
                        ...List.generate(5, (index) => Icon(
                          Icons.star,
                          color: Colors.amber,
                          size: 11,
                        )),
                        const SizedBox(width: 3),
                        Flexible(
                          child: Text(
                            '(${_formatRatingCount(ratingCount)})',
                            style: robotoRegular.copyWith(
                              fontSize: Dimensions.fontSizeExtraSmall,
                              color: Theme.of(context).disabledColor,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    // Delivery time
                    Text(
                      deliveryTime,
                      style: robotoMedium.copyWith(
                        fontSize: Dimensions.fontSizeExtraSmall,
                        color: Colors.grey.shade600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    // Price section
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Flexible(
                              child: Text(
                                '₹${item.price.toStringAsFixed(0)}',
                                style: robotoBold.copyWith(fontSize: Dimensions.fontSizeSmall),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            if (hasDiscount) ...[
                              const SizedBox(width: 4),
                              Flexible(
                                child: Text(
                                  '₹${originalPrice.toStringAsFixed(0)}',
                                  style: robotoMedium.copyWith(
                                    fontSize: Dimensions.fontSizeExtraSmall,
                                    color: Colors.grey,
                                    decoration: TextDecoration.lineThrough,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ],
                        ),
                        if (hasDiscount)
                          Padding(
                            padding: const EdgeInsets.only(top: 1),
                            child: Text(
                              '${discountPercent.toStringAsFixed(0)}% OFF',
                              style: robotoMedium.copyWith(
                                fontSize: Dimensions.fontSizeExtraSmall,
                                color: Colors.blue,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  int _getRatingCount(int itemId) {
    // Demo rating counts
    final counts = [45291, 105000, 1234, 5678, 9012, 3456, 7890, 2345, 6789, 4567, 8901, 3456];
    return counts[itemId % counts.length];
  }

  String _formatRatingCount(int count) {
    if (count >= 100000) {
      return '${(count / 100000).toStringAsFixed(2)} lac';
    } else if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}K';
    }
    return count.toString();
  }

  String _getPackSize(ThirtyMinuteItemModel item) {
    final name = item.name.toLowerCase();
    if (name.contains('(500g)') || name.contains('500g')) return '500 g';
    if (name.contains('(1kg)') || name.contains('1kg')) return '1 kg';
    if (name.contains('(1l)') || name.contains('1l')) return '1 L';
    if (name.contains('(250g)') || name.contains('250g')) return '250 g';
    if (name.contains('(300g)') || name.contains('300g')) return '300 g';
    if (name.contains('(200g)') || name.contains('200g')) return '200 g';
    if (name.contains('(150ml)') || name.contains('150ml')) return '150 ml';
    if (name.contains('(12 pcs)') || name.contains('12 pcs')) return '12 pcs';
    if (name.contains('(100g)') || name.contains('100g')) return '100 g';
    if (name.contains('(51g)') || name.contains('51g')) return '51 g';
    if (item.tags.isNotEmpty) return item.tags.first;
    return '1 pc';
  }

  String _extractDeliveryTime(String etaLabel) {
    // Extract number from "ETA 15 mins" -> "15 MINS"
    final match = RegExp(r'(\d+)').firstMatch(etaLabel);
    if (match != null) {
      return '${match.group(1)} MINS';
    }
    return '30 MINS';
  }

  Widget _buildItemImage(BuildContext context) {
    final bool isNetworkImage = item.imagePath.toLowerCase().startsWith('http');

    if (isNetworkImage) {
      return CustomImage(
        image: item.imagePath,
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
      );
    }

    return Image.asset(
      item.imagePath,
      width: double.infinity,
      height: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return _imagePlaceholder(context, height: 150);
      },
    );
  }

  Widget _imagePlaceholder(
    BuildContext context, {
    required double height,
    bool showLoader = false,
  }) {
    return Container(
      height: height,
      width: double.infinity,
      color: Theme.of(context).disabledColor.withOpacity(0.08),
      alignment: Alignment.center,
      child: showLoader
          ? SizedBox(
              height: 22,
              width: 22,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(Theme.of(context).primaryColor),
              ),
            )
          : Icon(
              Icons.image_not_supported_outlined,
              color: Theme.of(context).disabledColor,
            ),
    );
  }
}

class ThirtyMinuteActiveOrderCard extends StatelessWidget {
  final ThirtyMinuteOrderModel order;
  final List<String> timelineLabels;
  final Function(ThirtyMinuteOrderModel) onTrack;
  final VoidCallback onCancel;
  const ThirtyMinuteActiveOrderCard({
    super.key,
    required this.order,
    required this.timelineLabels,
    required this.onTrack,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    final int safeIndex = order.statusIndex.clamp(0, timelineLabels.length - 1);
    final progressLabel = order.isCancelled
        ? 'Order Cancelled'
        : timelineLabels[safeIndex];

    return Container(
      padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(Dimensions.radiusLarge),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                order.isCancelled ? Icons.cancel_outlined : Icons.delivery_dining,
                color: order.isCancelled ? Colors.red : Theme.of(context).primaryColor,
              ),
              const SizedBox(width: Dimensions.paddingSizeSmall),
              Text(
                order.isCancelled ? '30-min order cancelled' : '30-min delivery is on it',
                style: robotoBold,
              ),
            ],
          ),
          const SizedBox(height: Dimensions.paddingSizeSmall),
          Text(
            '${order.item.name} • ${order.item.storeName}',
            style: robotoMedium,
          ),
          Text(
            'Status: $progressLabel',
            style: robotoRegular.copyWith(color: Theme.of(context).hintColor),
          ),
          const SizedBox(height: Dimensions.paddingSizeDefault),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () => onTrack(order),
                  child: const Text('Track order'),
                ),
              ),
              const SizedBox(width: Dimensions.paddingSizeSmall),
              if (!order.isCancelled && order.statusIndex < timelineLabels.length - 1)
                TextButton(
                  onPressed: onCancel,
                  style: TextButton.styleFrom(foregroundColor: Colors.red),
                  child: const Text('Cancel'),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class ThirtyMinuteTrackingSheet extends StatelessWidget {
  final ThirtyMinuteOrderModel order;
  final List<String> timelineLabels;
  final VoidCallback onCancel;
  const ThirtyMinuteTrackingSheet({
    super.key,
    required this.order,
    required this.timelineLabels,
    required this.onCancel,
  });

  static const List<IconData> _icons = [
    Icons.receipt_long,
    Icons.verified,
    Icons.inventory_2,
    Icons.delivery_dining,
    Icons.home_filled,
  ];

  @override
  Widget build(BuildContext context) {
    final cardColor = Theme.of(context).cardColor;
    final currentIndex = order.statusIndex.clamp(0, timelineLabels.length - 1);
    final mediaQuery = MediaQuery.of(context);

    return Container(
      padding: EdgeInsets.only(
        left: Dimensions.paddingSizeLarge,
        right: Dimensions.paddingSizeLarge,
        top: Dimensions.paddingSizeLarge,
        bottom: mediaQuery.viewInsets.bottom + Dimensions.paddingSizeLarge,
      ),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(Dimensions.radiusExtraLarge),
          topRight: Radius.circular(Dimensions.radiusExtraLarge),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 52,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(50),
              ),
            ),
          ),
          const SizedBox(height: Dimensions.paddingSizeLarge),
          Text(
            'Track your 30-min delivery',
            style: robotoBold.copyWith(fontSize: Dimensions.fontSizeExtraLarge),
          ),
          const SizedBox(height: Dimensions.paddingSizeSmall),
          Text(
            'Order #${order.orderNumber}',
            style: robotoMedium.copyWith(color: Theme.of(context).hintColor),
          ),
          const SizedBox(height: Dimensions.paddingSizeLarge),
          _TimelineRow(
            labels: timelineLabels,
            icons: _icons,
            currentIndex: currentIndex,
            isCancelled: order.isCancelled,
          ),
          const SizedBox(height: Dimensions.paddingSizeLarge),
          if (order.isCancelled)
            _CancelledBanner(order: order)
          else
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Got it'),
                  ),
                ),
                const SizedBox(width: Dimensions.paddingSizeSmall),
                if (currentIndex < timelineLabels.length - 1)
                  TextButton(
                    onPressed: () {
                      onCancel();
                      Navigator.of(context).pop();
                    },
                    style: TextButton.styleFrom(foregroundColor: Colors.red),
                    child: const Text('Cancel order'),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

class _TimelineRow extends StatelessWidget {
  final List<String> labels;
  final List<IconData> icons;
  final int currentIndex;
  final bool isCancelled;
  const _TimelineRow({
    required this.labels,
    required this.icons,
    required this.currentIndex,
    required this.isCancelled,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            for (int i = 0; i < labels.length; i++) ...[
              _TimelineStep(
                label: labels[i],
                icon: icons[i],
                isCompleted: !isCancelled && i <= currentIndex,
                isCurrent: !isCancelled && i == currentIndex,
              ),
              if (i != labels.length - 1)
                Expanded(
                  child: Container(
                    height: 2,
                    color: _connectorColor(context, i < currentIndex, isCancelled),
                  ),
                ),
            ],
          ],
        ),
        if (isCancelled) ...[
          const SizedBox(height: Dimensions.paddingSizeLarge),
          Row(
            children: [
              Icon(Icons.cancel, color: Colors.red.shade600),
              const SizedBox(width: 8),
              Text(
                'Order Cancelled',
                style: robotoBold.copyWith(color: Colors.red.shade600),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Color _connectorColor(BuildContext context, bool completed, bool isCancelled) {
    if (isCancelled) {
      return Colors.red.shade200;
    }
    return completed ? Theme.of(context).primaryColor : Colors.grey.shade300;
  }
}

class _TimelineStep extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isCompleted;
  final bool isCurrent;
  const _TimelineStep({
    required this.label,
    required this.icon,
    required this.isCompleted,
    required this.isCurrent,
  });

  @override
  Widget build(BuildContext context) {
    final Color fillColor;
    final Color borderColor;
    if (isCompleted) {
      fillColor = Theme.of(context).primaryColor;
      borderColor = fillColor;
    } else if (isCurrent) {
      fillColor = Theme.of(context).primaryColor.withOpacity(0.15);
      borderColor = Theme.of(context).primaryColor;
    } else {
      fillColor = Colors.grey.shade200;
      borderColor = Colors.grey.shade400;
    }

    return Column(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          width: isCurrent ? 48 : 40,
          height: isCurrent ? 48 : 40,
          decoration: BoxDecoration(
            color: fillColor,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: borderColor, width: isCurrent ? 3 : 1),
          ),
          child: Icon(
            icon,
            color: isCompleted ? Colors.white : borderColor,
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: 64,
          child: Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: robotoMedium.copyWith(
              fontSize: Dimensions.fontSizeSmall,
              color: isCompleted || isCurrent ? Theme.of(context).primaryColor : Colors.grey,
            ),
          ),
        ),
      ],
    );
  }
}

class _CancelledBanner extends StatelessWidget {
  final ThirtyMinuteOrderModel order;
  const _CancelledBanner({required this.order});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
        border: Border.all(color: Colors.red.shade100),
      ),
      child: Row(
        children: [
          Icon(Icons.cancel, color: Colors.red.shade400),
          const SizedBox(width: Dimensions.paddingSizeSmall),
          Expanded(
            child: Text(
              'Order #${order.orderNumber} was cancelled. Need help? Reach out to support through chat.',
              style: robotoMedium.copyWith(color: Colors.red.shade400),
            ),
          ),
        ],
      ),
    );
  }
}

