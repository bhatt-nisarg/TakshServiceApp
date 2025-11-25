import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';

class OrderStatusHeaderWidget extends StatelessWidget {
  final String? orderStatus;
  
  const OrderStatusHeaderWidget({
    super.key,
    required this.orderStatus,
  });

  bool _isStatusActive(String status) {
    if (orderStatus == null) return false;
    
    // Order Placed - always active if order exists
    if (status == 'order_placed') {
      return true;
    }
    
    // Order Accepted - active when status is accepted, confirmed, or beyond
    if (status == 'order_accepted') {
      return orderStatus == 'accepted' || 
             orderStatus == 'confirmed' || 
             orderStatus == 'processing' ||
             orderStatus == 'handover' ||
             orderStatus == 'picked_up' ||
             orderStatus == 'delivered';
    }
    
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: Dimensions.paddingSizeDefault,
        vertical: Dimensions.paddingSizeSmall,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildStatusBadge(
            context,
            'order_placed'.tr,
            _isStatusActive('order_placed'),
            Icons.shopping_cart,
          ),
          const SizedBox(width: Dimensions.paddingSizeDefault),
          Container(
            width: 30,
            height: 2,
            color: _isStatusActive('order_accepted')
                ? Theme.of(context).primaryColor
                : Theme.of(context).disabledColor.withOpacity(0.3),
          ),
          const SizedBox(width: Dimensions.paddingSizeDefault),
          _buildStatusBadge(
            context,
            'order_accepted'.tr,
            _isStatusActive('order_accepted'),
            Icons.check_circle,
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(
    BuildContext context,
    String label,
    bool isActive,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: Dimensions.paddingSizeDefault,
        vertical: Dimensions.paddingSizeSmall,
      ),
      decoration: BoxDecoration(
        color: isActive
            ? Theme.of(context).primaryColor.withOpacity(0.1)
            : Theme.of(context).disabledColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
        border: Border.all(
          color: isActive
              ? Theme.of(context).primaryColor
              : Theme.of(context).disabledColor.withOpacity(0.3),
          width: 1.5,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 18,
            color: isActive
                ? Theme.of(context).primaryColor
                : Theme.of(context).disabledColor,
          ),
          const SizedBox(width: Dimensions.paddingSizeSmall),
          Text(
            label,
            style: robotoMedium.copyWith(
              fontSize: Dimensions.fontSizeDefault,
              color: isActive
                  ? Theme.of(context).primaryColor
                  : Theme.of(context).textTheme.bodyLarge?.color?.withOpacity(0.6),
            ),
          ),
        ],
      ),
    );
  }
}

