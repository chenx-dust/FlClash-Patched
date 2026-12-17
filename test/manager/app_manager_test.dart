import 'dart:async';

import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/manager/app_manager.dart';
import 'package:fl_clash/providers/providers.dart';
import 'package:fl_clash/state.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _RecordingLocationPermissions extends LocationPermissions {
  int refreshCalls = 0;

  @override
  Future<void> refresh() async {
    refreshCalls++;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const windowChannel = MethodChannel('window_manager');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  late bool isVisible;
  late bool isMinimized;
  late ProviderContainer container;
  late _RecordingLocationPermissions locationPermissions;

  setUp(() {
    isVisible = true;
    isMinimized = false;
    locationPermissions = _RecordingLocationPermissions();
    debouncer.cancel(FunctionTag.background);
    throttler.cancel(FunctionTag.foreground);
    globalState.isBackground.value = false;
    render?.resume();
    foregroundTicker.resume();
    messenger.setMockMethodCallHandler(windowChannel, (call) async {
      return switch (call.method) {
        'isVisible' => isVisible,
        'isMinimized' => isMinimized,
        _ => null,
      };
    });
    container = ProviderContainer(
      overrides: [
        locationPermissionsProvider.overrideWith(() => locationPermissions),
      ],
    );
    globalState.container = container;
  });

  tearDown(() {
    debouncer.cancel(FunctionTag.background);
    throttler.cancel(FunctionTag.foreground);
    globalState.isBackground.value = false;
    render?.resume();
    foregroundTicker.resume();
    messenger.setMockMethodCallHandler(windowChannel, null);
    container.dispose();
  });

  Future<void> pumpManager(WidgetTester tester) async {
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const Directionality(
          textDirection: TextDirection.ltr,
          child: AppStateManager(child: SizedBox(width: 200, height: 200)),
        ),
      ),
    );
  }

  testWidgets(
    'inactive backgrounds hidden desktop window and keeps visible unfocused',
    (tester) async {
      await pumpManager(tester);
      if (!system.isDesktop) return;

      isVisible = false;
      isMinimized = false;
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      await tester.pump();
      expect(globalState.isBackground.value, isTrue);

      globalState.handleForeground();
      isVisible = true;
      isMinimized = false;
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      await tester.pump();
      expect(globalState.isBackground.value, isFalse);

      debouncer.cancel(FunctionTag.background);
      throttler.cancel(FunctionTag.foreground);
    },
  );

  testWidgets(
    'stale inactive check ignored when resumed or restored before completion',
    (tester) async {
      await pumpManager(tester);
      if (!system.isDesktop) return;

      var visibleCompleter = Completer<bool>();
      var minimizedCompleter = Completer<bool>();
      messenger.setMockMethodCallHandler(windowChannel, (call) {
        return switch (call.method) {
          'isVisible' => visibleCompleter.future,
          'isMinimized' => minimizedCompleter.future,
          _ => Future<Object?>.value(),
        };
      });

      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      await tester.pump();
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pump();
      visibleCompleter.complete(false);
      minimizedCompleter.complete(true);
      await tester.pump();
      expect(globalState.isBackground.value, isFalse);

      visibleCompleter = Completer<bool>();
      minimizedCompleter = Completer<bool>();
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      await tester.pump();
      globalState.handleForeground();
      await tester.pump();
      visibleCompleter.complete(false);
      minimizedCompleter.complete(true);
      await tester.pump();
      expect(globalState.isBackground.value, isFalse);

      visibleCompleter = Completer<bool>();
      minimizedCompleter = Completer<bool>();
      globalState.handleBackground();
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      await tester.pump();
      visibleCompleter.complete(true);
      await tester.pump();
      globalState.handleForeground();
      await tester.pump();
      minimizedCompleter.complete(true);
      await tester.pump();
      expect(globalState.isBackground.value, isFalse);

      visibleCompleter = Completer<bool>();
      minimizedCompleter = Completer<bool>();
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      await tester.pump();
      await tester.pumpWidget(const SizedBox.shrink());
      visibleCompleter.complete(false);
      minimizedCompleter.complete(true);
      await tester.pump();
      expect(globalState.isBackground.value, isFalse);

      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      debouncer.cancel(FunctionTag.background);
      throttler.cancel(FunctionTag.foreground);
    },
  );

  testWidgets('resumed refreshes location permissions only with excludeSSIDs', (
    tester,
  ) async {
    await pumpManager(tester);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    expect(locationPermissions.refreshCalls, 0);

    final withSsidsPermissions = _RecordingLocationPermissions();
    final withSsids = ProviderContainer(
      overrides: [
        excludeSSIDsProvider.overrideWithValue(const ['Office']),
        locationPermissionsProvider.overrideWith(() => withSsidsPermissions),
      ],
    );
    addTearDown(withSsids.dispose);
    globalState.container = withSsids;
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: withSsids,
        child: const Directionality(
          textDirection: TextDirection.ltr,
          child: AppStateManager(
            key: ValueKey('with-ssids'),
            child: SizedBox(width: 200, height: 200),
          ),
        ),
      ),
    );
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    expect(withSsidsPermissions.refreshCalls, 1);

    debouncer.cancel(FunctionTag.background);
    throttler.cancel(FunctionTag.foreground);
  });

  testWidgets('hover while backgrounded does not resume render', (
    tester,
  ) async {
    await pumpManager(tester);
    if (!system.isDesktop) return;

    globalState.handleBackground();
    expect(tester.binding.platformDispatcher.onBeginFrame, isNull);

    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await gesture.addPointer(location: Offset.zero);
    addTearDown(gesture.removePointer);
    await gesture.moveTo(const Offset(50, 50));

    expect(tester.binding.platformDispatcher.onBeginFrame, isNull);
    globalState.handleForeground();
    debouncer.cancel(FunctionTag.background);
    throttler.cancel(FunctionTag.foreground);
  });

  test('handleBackground pauses foregroundTicker immediately', () async {
    var ticks = 0;
    foregroundTicker.updateSettings(
      interval: const Duration(milliseconds: 50),
      slowInterval: const Duration(milliseconds: 100),
    );
    foregroundTicker.register('test', () => ticks++);
    addTearDown(() {
      foregroundTicker.unregister('test');
      foregroundTicker.updateSettings(
        interval: const Duration(seconds: 1),
        slowInterval: const Duration(seconds: 2),
      );
    });

    globalState.handleBackground();
    await Future<void>.delayed(const Duration(milliseconds: 120));
    expect(ticks, 0);
  });
}
