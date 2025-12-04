import 'dart:async';

import 'package:get/get.dart';
import 'package:sixam_mart/features/address/domain/models/address_model.dart';
import 'package:sixam_mart/features/home/domain/models/thirty_minute_delivery_models.dart';
import 'package:sixam_mart/features/order/controllers/order_controller.dart';
import 'package:sixam_mart/helper/route_helper.dart';

class ThirtyMinuteDeliveryController extends GetxController {
  final List<String> _timelineLabels = const [
    'Order Placed',
    'Order Accepted',
    'Order Picked',
    'Out for Delivery',
    'Delivered',
  ];

  bool _modeEnabled = false;
  AddressModel? _selectedAddress;
  ThirtyMinuteOrderModel? _activeOrder;
  Timer? _statusTimer;

  List<ThirtyMinuteItemModel> _items = List.from(ThirtyMinuteItemModel.demoItems);

  bool get modeEnabled => _modeEnabled;
  AddressModel? get selectedAddress => _selectedAddress;
  List<ThirtyMinuteItemModel> get items => _items;
  ThirtyMinuteOrderModel? get activeOrder => _activeOrder;
  List<String> get timelineLabels => _timelineLabels;

  void enableMode(AddressModel? address) {
    _selectedAddress = address;
    _modeEnabled = true;
    update();
  }

  void disableMode() {
    _modeEnabled = false;
    _statusTimer?.cancel();
    _activeOrder = null;
    update();
  }

  void setAddressIfAvailable(AddressModel? address) {
    if(address == null) {
      // Enable mode even without address
      enableMode(null);
      return;
    }
    enableMode(address);
  }

  void placeDemoOrder(ThirtyMinuteItemModel item) {
    final order = ThirtyMinuteOrderModel(
      orderNumber: _generateOrderId(),
      item: item,
      statusIndex: 1, // Order Accepted automatically for demo flow
      createdAt: DateTime.now(),
    );
    _activeOrder = order;
    
    // Add to OrderController
    if (Get.isRegistered<OrderController>()) {
      Get.find<OrderController>().addThirtyMinuteOrder(order);
    }
    
    _statusTimer?.cancel();
    _statusTimer = Timer.periodic(const Duration(seconds: 12), (_) => _advanceStatus());
    update();
    
    // Navigate to orders screen
    Get.toNamed(RouteHelper.getOrderRoute());
  }

  void _advanceStatus() {
    if(_activeOrder == null || _activeOrder!.isCancelled) {
      _statusTimer?.cancel();
      return;
    }
    if(_activeOrder!.statusIndex >= _timelineLabels.length - 1) {
      _statusTimer?.cancel();
      return;
    }
    _activeOrder = _activeOrder!.copyWith(statusIndex: _activeOrder!.statusIndex + 1);
    
    // Update in OrderController
    if (Get.isRegistered<OrderController>()) {
      Get.find<OrderController>().updateThirtyMinuteOrder(_activeOrder!);
    }
    
    update();
  }

  void cancelActiveOrder() {
    if(_activeOrder == null) return;
    _statusTimer?.cancel();
    _activeOrder = _activeOrder!.copyWith(isCancelled: true);
    
    // Update in OrderController
    if (Get.isRegistered<OrderController>()) {
      Get.find<OrderController>().updateThirtyMinuteOrder(_activeOrder!);
    }
    
    update();
  }

  @override
  void onClose() {
    _statusTimer?.cancel();
    super.onClose();
  }

  String _generateOrderId() {
    final millis = DateTime.now().millisecondsSinceEpoch.toString();
    return 'TMD-${millis.substring(millis.length - 6)}';
  }
}

