import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:gymlive/main.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('Watch stats use pure black in $brightness', (tester) async {
      tester.platformDispatcher.platformBrightnessTestValue = brightness;
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
      tester.view.physicalSize = const Size.square(384);
      tester.view.devicePixelRatio = 2;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('workout'),
        (_) async => null,
      );
      await tester.pumpWidget(const WearSenderApp());
      expect(find.text('Workout Not Started'), findsOneWidget);
      expect(find.text('0 BPM'), findsOneWidget);
      final surface = find.ancestor(
        of: find.text('Current Stats'),
        matching: find.byType(Material),
      ).first;
      expect(tester.widget<Material>(surface).color, Colors.black);
    });
  }
}
