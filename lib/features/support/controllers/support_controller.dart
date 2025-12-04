import 'package:get/get.dart';
import 'package:get/get_connect/http/src/response/response.dart';
import 'package:sixam_mart/api/api_client.dart';
import 'package:sixam_mart/common/models/response_model.dart';
import 'package:sixam_mart/util/app_constants.dart';
import 'package:sixam_mart/common/widgets/custom_snackbar.dart';

class SupportController extends GetxController implements GetxService {
  final ApiClient apiClient;
  SupportController({required this.apiClient});

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<ResponseModel> submitCallBackRequest(String email, String message) async {
    _isLoading = true;
    update();
    
    try {
      Map<String, dynamic> body = {
        'email': email,
        'message': message,
        'type': 'call_back_request',
      };
      
      Response response = await apiClient.postData(
        AppConstants.callBackRequestUri,
        body,
      );
      
      _isLoading = false;
      update();
      
      if (response.statusCode == 200) {
        showCustomSnackBar(response.body['message'] ?? 'call_back_request_submitted'.tr, isError: false);
        return ResponseModel(true, response.body['message'] ?? 'call_back_request_submitted'.tr);
      } else {
        showCustomSnackBar(response.statusText ?? 'something_went_wrong'.tr);
        return ResponseModel(false, response.statusText ?? 'something_went_wrong'.tr);
      }
    } catch (e) {
      _isLoading = false;
      update();
      showCustomSnackBar('something_went_wrong'.tr);
      return ResponseModel(false, 'something_went_wrong'.tr);
    }
  }
}

