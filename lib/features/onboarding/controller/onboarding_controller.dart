import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class OnboardingController extends GetxController {
  static OnboardingController get instance => Get.find();
  final isThirdScreen = false.obs;

}