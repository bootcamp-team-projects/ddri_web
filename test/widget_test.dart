import 'package:ddri_web/app.dart';
import 'package:ddri_web/view/user_view.dart';
import 'package:ddri_web/view/user/user_search_area.dart';
import 'package:ddri_web/vm/user_page_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

class OfflineUserController extends UserPageController {
  @override
  Future<void> fetchCurrentLocation() async {
    isLoadingLocation.value = false;
    errorMessage.value = '테스트: 위치 권한 없음';
  }
}

void main() {
  testWidgets('User route renders even without device location or API', (tester) async {
    Get.testMode = true;
    Get.put<UserPageController>(OfflineUserController(), permanent: true);
    addTearDown(() {
      Get.reset();
      Get.testMode = false;
    });
    await tester.binding.setSurfaceSize(const Size(1280, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const App());
    // Map/loading widgets may animate continuously. Do not wait for all frames.
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(UserView), findsOneWidget);
    expect(find.byType(UserSearchArea), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 500));
  });
}
