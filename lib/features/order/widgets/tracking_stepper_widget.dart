import 'package:flutter/material.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';

class TrackingStepperWidget extends StatelessWidget {
  final String? status;
  final bool takeAway;
  const TrackingStepperWidget({super.key, required this.status, required this.takeAway});

  static const List<_TimelineStep> _steps = [
    _TimelineStep(
      label: 'Order Placed',
      description: 'We received your order and shared a confirmation instantly.',
      icon: Icons.shopping_bag_outlined,
      statusTriggers: {'pending', 'placed'},
    ),
    _TimelineStep(
      label: 'Order Accepted',
      description: 'The store has confirmed item availability.',
      icon: Icons.verified_outlined,
      statusTriggers: {'accepted', 'confirmed'},
    ),
    _TimelineStep(
      label: 'Order Picked',
      description: 'Items are packed and ready to leave the store.',
      icon: Icons.inventory_2_outlined,
      statusTriggers: {'processing', 'packed'},
    ),
    _TimelineStep(
      label: 'Order Shipped',
      description: 'Your parcel has left the origin facility.',
      icon: Icons.local_shipping_outlined,
      statusTriggers: {'handover', 'shipped'},
    ),
    _TimelineStep(
      label: 'Order On The Way',
      description: 'A courier is transporting the parcel to your city.',
      icon: Icons.airport_shuttle_outlined,
      statusTriggers: {'picked_up', 'in_transit', 'on_the_way'},
    ),
    _TimelineStep(
      label: 'Order Received at Last Mile Center',
      description: 'Package scanned at the last-mile hub for final routing.',
      icon: Icons.hub_outlined,
      statusTriggers: {'last_mile', 'received_center'},
    ),
    _TimelineStep(
      label: 'Out for Delivery',
      description: 'Your courier started the neighborhood run.',
      icon: Icons.delivery_dining_outlined,
      statusTriggers: {'out_for_delivery'},
    ),
    _TimelineStep(
      label: 'Order Delivered',
      description: 'Delivery confirmed. Hope you enjoy it!',
      icon: Icons.home_filled,
      statusTriggers: {'delivered', 'completed'},
    ),
    _TimelineStep(
      label: 'Order Cancelled',
      description: 'This order was cancelled. Contact support if unexpected.',
      icon: Icons.cancel_outlined,
      statusTriggers: {'canceled', 'cancelled', 'failed'},
      accentColor: Colors.red,
    ),
    _TimelineStep(
      label: 'Order Rescheduled',
      description: 'Delivery was moved to a new time window.',
      icon: Icons.schedule_send_outlined,
      statusTriggers: {'rescheduled'},
      accentColor: Colors.amber,
    ),
    _TimelineStep(
      label: 'Order Return/Replacement Started',
      description: 'Return or replacement pickup has been initiated.',
      icon: Icons.autorenew_outlined,
      statusTriggers: {'returned', 'return_initiated', 'replacement_started', 'refund_requested'},
      accentColor: Colors.deepPurple,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final int currentIndex = _resolveCurrentIndex(status).clamp(0, _steps.length - 1);
    final _TimelineStep currentStep = _steps[currentIndex];

    return Container(
      padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: Dimensions.paddingSizeSmall,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                takeAway ? '1-day pickup timeline' : '1-day delivery timeline',
                style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge),
              ),
              Chip(
                backgroundColor: (currentStep.accentColor ?? theme.primaryColor).withOpacity(0.12),
                labelPadding: const EdgeInsets.symmetric(horizontal: 10),
                side: BorderSide(color: (currentStep.accentColor ?? theme.primaryColor).withOpacity(0.5)),
                label: Text(
                  currentStep.label,
                  style: robotoMedium.copyWith(
                    color: currentStep.accentColor ?? theme.primaryColor,
                    fontSize: Dimensions.fontSizeSmall,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: Dimensions.paddingSizeSmall),
          Text(
            'Track every milestone of your 1-day fulfillment window below.',
            style: robotoRegular.copyWith(
              color: theme.textTheme.bodyMedium?.color?.withOpacity(0.7),
            ),
          ),
          const SizedBox(height: Dimensions.paddingSizeDefault),
          LayoutBuilder(
            builder: (context, constraints) {
              const double targetWidth = 150;
              final double nodeWidth = constraints.maxWidth / _steps.length;
              final double scaleFactor = (nodeWidth / targetWidth).clamp(0.4, 1.0);

              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: List.generate(_steps.length, (index) {
                  final step = _steps[index];
                  final bool isCompleted = index < currentIndex;
                  final bool isCurrent = index == currentIndex;
                  final bool showLeftConnector = index != 0;
                  final bool showRightConnector = index != _steps.length - 1;
                  final bool leftActive = showLeftConnector && index <= currentIndex;
                  final bool rightActive = showRightConnector && index < currentIndex;
                  final Color highlightColor = step.accentColor != null && (isCompleted || isCurrent)
                      ? step.accentColor!
                      : theme.primaryColor;

                  return SizedBox(
                    width: nodeWidth,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: Dimensions.paddingSizeExtraSmall * 0.5,
                      ),
                      child: _HorizontalTimelineNode(
                        step: step,
                        isCompleted: isCompleted,
                        isCurrent: isCurrent,
                        showLeftConnector: showLeftConnector,
                        showRightConnector: showRightConnector,
                        leftActive: leftActive,
                        rightActive: rightActive,
                        highlightColor: highlightColor,
                        progressColor: theme.primaryColor,
                        scaleFactor: scaleFactor,
                      ),
                    ),
                  );
                }),
              );
            },
          ),
        ],
      ),
    );
  }

  int _resolveCurrentIndex(String? status) {
    if (status == null) {
      return 0;
    }
    final String normalized = status.toLowerCase();
    for (int i = 0; i < _steps.length; i++) {
      if (_steps[i].statusTriggers.contains(normalized)) {
        return i;
      }
    }
    switch (normalized) {
      case 'pending':
        return 0;
      case 'accepted':
      case 'confirmed':
        return 1;
      case 'processing':
      case 'packed':
        return 2;
      case 'handover':
      case 'shipped':
        return 3;
      case 'picked_up':
      case 'in_transit':
        return 4;
      case 'out_for_delivery':
        return 6;
      case 'delivered':
      case 'completed':
        return 7;
      case 'canceled':
      case 'cancelled':
      case 'failed':
        return 8;
      case 'rescheduled':
        return 9;
      case 'returned':
      case 'return_initiated':
      case 'replacement_started':
      case 'refund_requested':
        return 10;
      default:
        return 0;
    }
  }

}

class _HorizontalTimelineNode extends StatelessWidget {
  final _TimelineStep step;
  final bool isCompleted;
  final bool isCurrent;
  final bool showLeftConnector;
  final bool showRightConnector;
  final bool leftActive;
  final bool rightActive;
  final Color highlightColor;
  final Color progressColor;
  final double scaleFactor;
  const _HorizontalTimelineNode({
    required this.step,
    required this.isCompleted,
    required this.isCurrent,
    required this.showLeftConnector,
    required this.showRightConnector,
    required this.leftActive,
    required this.rightActive,
    required this.highlightColor,
    required this.progressColor,
    required this.scaleFactor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final double iconContainerSize = 44 * scaleFactor;
    final double iconSize = 22 * scaleFactor;
    final Color indicatorBorderColor = isCompleted || isCurrent ? highlightColor : Colors.grey.shade400;
    final Color indicatorFillColor = isCompleted
        ? highlightColor
        : isCurrent
            ? highlightColor.withOpacity(0.12)
            : theme.cardColor;
    final Color progressTone = step.accentColor ?? progressColor;
    final Color leftConnectorColor = leftActive ? progressTone : Colors.grey.shade300;
    final Color rightConnectorColor = rightActive ? progressTone : Colors.grey.shade300;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          height: 48 * scaleFactor + 12,
          child: Row(
            children: [
              if (showLeftConnector)
                Expanded(
                  child: Container(
                    height: 2,
                    color: leftConnectorColor,
                  ),
                ),
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: iconContainerSize,
                height: iconContainerSize,
                decoration: BoxDecoration(
                  color: indicatorFillColor,
                  borderRadius: BorderRadius.circular(iconContainerSize / 2),
                  border: Border.all(color: indicatorBorderColor, width: isCurrent ? 3 : 1.5),
                ),
                child: Icon(
                  step.icon,
                  color: isCompleted ? Colors.white : indicatorBorderColor,
                  size: iconSize,
                ),
              ),
              if (showRightConnector)
                Expanded(
                  child: Container(
                    height: 2,
                    color: rightConnectorColor,
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Tooltip(
          message: step.description,
          child: Text(
            step.label,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: robotoMedium.copyWith(
              fontSize: Dimensions.fontSizeSmall * scaleFactor.clamp(0.85, 1),
              color: isCurrent ? highlightColor : theme.textTheme.bodyMedium?.color?.withOpacity(isCompleted ? 0.9 : 0.6),
            ),
          ),
        ),
      ],
    );
  }
}

class _TimelineStep {
  final String label;
  final String description;
  final IconData icon;
  final Set<String> statusTriggers;
  final Color? accentColor;
  const _TimelineStep({
    required this.label,
    required this.description,
    required this.icon,
    required this.statusTriggers,
    this.accentColor,
  });
}
