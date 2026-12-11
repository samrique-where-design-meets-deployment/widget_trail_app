import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widget_trail/main.dart';

void main() {
  test('catalog covers all 82 sections and their example classes', () {
    final store = TrailStore();

    expect(store.allLessons, hasLength(82));
    expect(store.allLessons.map((lesson) => lesson.id).toSet(), hasLength(82));
    expect(
      store.allLessons
          .firstWhere((lesson) => lesson.id == 'http_employees')
          .classes,
      contains('Employee'),
    );
    expect(
      store.allLessons
          .firstWhere((lesson) => lesson.id == 'guided-state-management')
          .classes,
      contains('TrailStore'),
    );
    store.dispose();
  });

  test('ChangeNotifier shares filters, bookmarks, and completion', () {
    final store = TrailStore();
    var notifications = 0;
    store.addListener(() => notifications++);

    store.setCategory('State');
    expect(store.visibleLessons, isNotEmpty);
    expect(store.visibleLessons.every((lesson) => lesson.category == 'State'),
        isTrue);

    store.setQuery('TrailStore');
    expect(store.visibleLessons, hasLength(1));
    final lesson = store.visibleLessons.single;
    store.toggleBookmark(lesson);
    store.toggleComplete(lesson);

    expect(store.savedLessons, contains(lesson));
    expect(store.completed, contains(lesson.id));
    expect(notifications, 4);
    store.dispose();
  });

  testWidgets('home introduces the full Widget Trail catalog', (tester) async {
    await tester.pumpWidget(const WidgetTrailApp());

    expect(find.text('Widget Trail'), findsOneWidget);
    expect(find.textContaining('Explore all 82 sections'), findsOneWidget);
  });

  testWidgets('a section can be completed and bookmarked from its lesson',
      (tester) async {
    await tester.pumpWidget(const WidgetTrailApp());

    await tester.tap(find.text('Learn'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('lesson-search')),
      'Alert Dialog',
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Alert Dialog').last);
    await tester.pumpAndSettle();

    expect(find.text('What you’ll learn'), findsOneWidget);
    expect(find.text('Example source'), findsNothing);
    expect(find.textContaining('Example classes'), findsNothing);
    await tester.scrollUntilVisible(
      find.text('Example code'),
      250,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.pumpAndSettle();
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is SelectableText &&
            widget.data?.contains('class MyApp') == true,
      ),
      findsOneWidget,
    );
    await tester.scrollUntilVisible(
      find.text('Copy code'),
      250,
      scrollable: find.byType(Scrollable).last,
    );
    String? copiedCode;
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') {
        copiedCode =
            (call.arguments as Map<dynamic, dynamic>)['text'] as String;
      }
      return null;
    });
    addTearDown(
      () => messenger.setMockMethodCallHandler(SystemChannels.platform, null),
    );
    await tester.tap(find.text('Copy code'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(copiedCode, contains('class MyApp'));

    await tester.tap(find.byTooltip('Save lesson'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Remove bookmark'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Mark complete'),
      250,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.text('Mark complete'));
    await tester.pumpAndSettle();
    expect(find.text('Mark as not finished'), findsOneWidget);
  });
}
