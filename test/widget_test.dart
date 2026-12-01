import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:medical_ui_app/main.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'package:medical_ui_app/screens/booking_overview.dart';
import 'package:medical_ui_app/screens/select_schedule_screen.dart';

Future<void> _loadMontserrat() async {
  final loader = FontLoader('Montserrat');
  for (final w in ['Light', 'Bold']) {
    final bytes = File('fonts/Montserrat/static/Montserrat-$w.ttf').readAsBytesSync();
    loader.addFont(Future.value(ByteData.view(bytes.buffer)));
  }
  await loader.load();
}

void _phoneSize(WidgetTester tester) {
  tester.view.physicalSize = const Size(1080, 2160);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
}

void main() {
  setUpAll(() async {
    await _loadMontserrat();
    VisibilityDetectorController.instance.updateInterval = Duration.zero;
  });

  testWidgets('app starts on the home tab with the next appointment', (tester) async {
    _phoneSize(tester);
    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(seconds: 3));
    expect(find.text('Next Appointment'), findsOneWidget);
    expect(find.text('Nearby Doctor'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('schedule page does not continue until a time range is picked', (tester) async {
    _phoneSize(tester);
    await tester.pumpWidget(ScreenUtilInit(
      designSize: const Size(360, 690),
      builder: (context, child) => const MaterialApp(
        home: Scaffold(body: Align(alignment: Alignment.bottomCenter, child: SelectSchedulePage())),
      ),
    ));
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text('Create Appointment'));
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(BookingOverviewPage), findsNothing);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('booking overview shows the chosen day and time range', (tester) async {
    _phoneSize(tester);
    await tester.pumpWidget(MaterialApp(
      home: BookingOverviewPage(
        selectedDay: DateTime(2026, 3, 14),
        startTime: const TimeOfDay(hour: 10, minute: 30),
        endTime: const TimeOfDay(hour: 11, minute: 0),
      ),
    ));
    await tester.pump(const Duration(seconds: 3));
    expect(find.textContaining('10:30 AM - 11:00 AM'), findsOneWidget);
    expect(find.textContaining('14'), findsWidgets);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });
}
