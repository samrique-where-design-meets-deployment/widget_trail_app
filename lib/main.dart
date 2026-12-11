import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const _brand = Color(0xFF2F6B57);
const _ink = Color(0xFF202923);
const _muted = Color(0xFF738078);
const _canvas = Color(0xFFF7F7F2);

void main() {
  runApp(const WidgetTrailApp());
}

class WidgetTrailApp extends StatefulWidget {
  const WidgetTrailApp({super.key});

  @override
  State<WidgetTrailApp> createState() => _WidgetTrailAppState();
}

class _WidgetTrailAppState extends State<WidgetTrailApp> {
  late final TrailStore _store = TrailStore();

  @override
  Widget build(BuildContext context) {
    return TrailStoreScope(
      store: _store,
      child: MaterialApp(
        title: 'Widget Trail',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: _canvas,
          colorScheme: ColorScheme.fromSeed(
            seedColor: _brand,
            surface: _canvas,
          ),
          textTheme: const TextTheme(
            headlineMedium: TextStyle(
              color: _ink,
              fontSize: 28,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.8,
            ),
            titleLarge: TextStyle(
              color: _ink,
              fontSize: 20,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.3,
            ),
            titleMedium: TextStyle(
              color: _ink,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
            bodyMedium: TextStyle(color: _muted, height: 1.5),
          ),
        ),
        home: const TrailHome(),
      ),
    );
  }

  @override
  void dispose() {
    _store.dispose();
    super.dispose();
  }
}

class Lesson {
  const Lesson({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.level,
    required this.minutes,
    required this.icon,
    required this.classes,
    required this.takeaways,
    required this.challenge,
  });

  final String id;
  final String title;
  final String subtitle;
  final String category;
  final String level;
  final int minutes;
  final IconData icon;
  final List<String> classes;
  final List<String> takeaways;
  final String challenge;
}

const _featuredLessons = <Lesson>[
  Lesson(
    id: 'first_stateless',
    title: 'Your first screen',
    subtitle: 'Build a screen from small, reusable widgets.',
    category: 'Foundations',
    level: 'Beginner',
    minutes: 8,
    icon: Icons.waving_hand_rounded,
    classes: ['MyApp', 'MyHomePage', 'CarWidget'],
    takeaways: [
      'Use MaterialApp to set up the app and its theme.',
      'Compose a screen with Scaffold, Text, and layout widgets.',
      'Keep a widget focused on one clear job.',
    ],
    challenge: 'Add a subtitle and an icon to your first screen.',
  ),
  Lesson(
    id: 'first_stateful',
    title: 'State that changes',
    subtitle: 'Make your interface react to a tap.',
    category: 'Foundations',
    level: 'Beginner',
    minutes: 10,
    icon: Icons.touch_app_rounded,
    classes: ['MyApp', 'Car', 'MyHomePage', 'MyHomePageState', 'CarWidget'],
    takeaways: [
      'Choose StatefulWidget when the UI has changing data.',
      'Update that data inside setState.',
      'Let Flutter rebuild the widgets that depend on the new value.',
    ],
    challenge: 'Turn a static greeting into a counter that increments.',
  ),
  Lesson(
    id: 'column_expanded',
    title: 'Layouts that flow',
    subtitle: 'Arrange content with rows, columns, and flexible space.',
    category: 'Layout',
    level: 'Beginner',
    minutes: 12,
    icon: Icons.view_quilt_rounded,
    classes: ['ColumnSpacedEvenly', 'HomeWidget'],
    takeaways: [
      'Use Row and Column to arrange children along an axis.',
      'Expanded shares the available space between children.',
      'Add Padding and Spacer to keep layouts comfortable.',
    ],
    challenge: 'Make a two-column profile layout that adapts to its content.',
  ),
  Lesson(
    id: 'buttons',
    title: 'Buttons & feedback',
    subtitle: 'Give every interaction a clear response.',
    category: 'Interaction',
    level: 'Beginner',
    minutes: 9,
    icon: Icons.ads_click_rounded,
    classes: ['ButtonApp', 'HomeWidget'],
    takeaways: [
      'Pick a button style that matches the importance of an action.',
      'Connect onPressed to a small, meaningful callback.',
      'Use a SnackBar to confirm an action without interrupting the flow.',
    ],
    challenge: 'Add a save action that shows a short confirmation.',
  ),
  Lesson(
    id: 'cards',
    title: 'Cards with character',
    subtitle: 'Group related details into tidy, reusable surfaces.',
    category: 'Layout',
    level: 'Beginner',
    minutes: 8,
    icon: Icons.style_rounded,
    classes: ['MyApp', 'News', 'NewsCard', 'NewsfeedWidget'],
    takeaways: [
      'Use Card to visually group information.',
      'Create consistent spacing with Padding and a Column.',
      'Make a card interactive with InkWell.',
    ],
    challenge: 'Design a course card with a title, icon, and action.',
  ),
  Lesson(
    id: 'listview_builder',
    title: 'Lists that scale',
    subtitle: 'Show long collections without building everything at once.',
    category: 'Layout',
    level: 'Intermediate',
    minutes: 11,
    icon: Icons.view_list_rounded,
    classes: ['MyApp', 'MyHomeWidget'],
    takeaways: [
      'ListView.builder creates visible items as they are needed.',
      'Give each item a stable key when the collection can change.',
      'Keep repeated row UI in a small widget.',
    ],
    challenge: 'Build a scrollable list of your favorite Flutter widgets.',
  ),
  Lesson(
    id: 'routes_named',
    title: 'Navigate between pages',
    subtitle: 'Give your app a clear path from one screen to another.',
    category: 'Navigation',
    level: 'Intermediate',
    minutes: 12,
    icon: Icons.alt_route_rounded,
    classes: [
      'Order',
      'Customer',
      'MyApp',
      'HomePageWidget',
      'CustomerWidget',
      'OrderWidget'
    ],
    takeaways: [
      'Give named routes readable, consistent names.',
      'Use Navigator to push a page and return from it.',
      'Pass only the data the next page needs.',
    ],
    challenge: 'Add a details page and a button that opens it.',
  ),
  Lesson(
    id: 'form_details',
    title: 'Forms that feel right',
    subtitle: 'Collect input and guide people through a simple form.',
    category: 'Interaction',
    level: 'Intermediate',
    minutes: 14,
    icon: Icons.edit_note_rounded,
    classes: [
      'PersonInfo',
      'MyApp',
      'HomePage',
      '_HomePageState',
      'AddressWidget'
    ],
    takeaways: [
      'Use a Form and GlobalKey to validate related fields.',
      'Keep a TextEditingController lifecycle inside State.',
      'Show clear validation messages close to the field.',
    ],
    challenge: 'Validate a name field before accepting a submission.',
  ),
  Lesson(
    id: 'future_builder_app',
    title: 'Load data asynchronously',
    subtitle: 'Show useful loading, success, and error states.',
    category: 'Data',
    level: 'Intermediate',
    minutes: 13,
    icon: Icons.cloud_download_rounded,
    classes: ['MyApp', 'HomeWidget', '_HomeWidgetState'],
    takeaways: [
      'A Future represents a result that arrives later.',
      'FutureBuilder can render different states of that result.',
      'Always give loading and error states a helpful UI.',
    ],
    challenge: 'Add a friendly empty state when your result has no items.',
  ),
  Lesson(
    id: 'sqlite_vocabulary',
    title: 'Keep data on device',
    subtitle: 'Explore a small vocabulary app backed by SQLite.',
    category: 'Data',
    level: 'Advanced',
    minutes: 18,
    icon: Icons.storage_rounded,
    classes: [
      'Word',
      'MyApp',
      'DbWidget',
      'HomeWidget',
      'WordWidget',
      'AddDialogWidget'
    ],
    takeaways: [
      'Represent each database row with a Dart model.',
      'Run database reads and writes asynchronously.',
      'Keep persistence details separate from the screen widgets.',
    ],
    challenge: 'Add a word to the vocabulary and show it in the list.',
  ),
];

const _sectionClasses = '''
alert_dialog|MyApp,HomeWidget,_HomeWidgetState
animated_container|MyApp,MyHomePage,_MyHomePageState
animated_list|Cat,MyApp,MyHomePage,_MyHomePageState
animated_progress_circle|MyApp,HomeWidget,_HomeWidgetState,ProgressCirclePainter
animated_text|MyApp,MyHomePage,_MyHomePageState
box_decoration|MyApp,MyHomePage,_MyHomePageState
buttons|ButtonApp,HomeWidget
button_enablement|MyApp,HomeWidget,_HomeWidgetState
cards|MyApp,News,NewsCard,NewsfeedWidget
column_expanded|ColumnSpacedEvenly,HomeWidget
column_spaced_evenly|ColumnSpacedEvenly,HomeWidget
constrained_box|MyApp,MyHomePage,_MyHomePageState
container|ContainerApp,HomeWidget,_HomeWidgetState
custom_dialog_gridview_settings|GridOptions,GridViewApp,CustomDialogWidget,_CustomDialogWidgetState,HomeWidget,_HomeWidgetState
debugging|MyApp,MyHomePage,_MyHomePageState
deserialize_manually|Person,MyApp,HomeWidget,_HomeWidgetState
deserialize_with_generated_code|Person,MyApp,HomeWidget,_HomeWidgetState
dismissable|Cat,MyApp,MyHomePage,_MyHomePageState
expanded|MyApp,HomeWidget,_HomeWidgetState
expansion_panel|ExpansionPanelData,MyApp,HomeWidget,_HomeWidgetState
fade_in_image|MyApp,MyHomePage
first_stateful|MyApp,Car,MyHomePage,MyHomePageState,CarWidget
first_stateless|MyApp,MyHomePage,CarWidget
flex|MyApp,HomeWidget,_MyHomePageState
flexible|MyApp,HomeWidget,_HomeWidgetState
form_details|PersonInfo,MyApp,HomePage,_HomePageState,AddressWidget,_AddressWidgetState
future_builder_app|MyApp,HomeWidget,_HomeWidgetState
gesture_app|GestureApp,HomeWidget,_HomeWidgetState
global_key_shared_state|MyApp,Widget1,_Widget1State,Widget2,Widget2State
global_key_shared_widget|MyApp,_MyAppState,Widget1,Widget2,CounterWidget,_CounterWidgetState
gridview_app|GridOptions,GridViewApp,HomeWidget,_HomeWidgetState
horizontal_list|HorizontalListApp
http_employees|Employee,PleaseWaitWidget,ApiWidget,MyApp,EmployeeListWidget,_EmployeeListWidgetState,EmployeeDetailWidget,_EmployeeDetailState
icon|IconApp,HomeWidget
inkwell|MyApp,MyHomePage,_MyHomePageState
input_decoration_themes|MyApp,HomeWidget
intl_dates_numbers|MyApp,MyHomePage
isolate_threading|WeatherApp,WeatherHomeWidget,_WeatherHomeWidgetState,WeatherErrorWidget,WeatherNotLoadedWidget,WeatherLoadedWidget,WeatherLoadingWidget,LocationWeather,LocationWeatherLoaderIsolate,IsolateEntryPointArgument,LocationWeatherLoaderManager
listview_builder|MyApp,MyHomeWidget
loading_image|LoadingImageApp,HomeWidget
local_keys_cat_voting|Cat,GridViewApp,HomeWidget,_HomeWidgetState,CatTile,_CatTileState
mixins|MyApp,Colorizer,CirclePainter,SquarePainter,CircleWidget,SquareWidget
nested_builders|Square,Bloc,BlocProvider,NestedBuildersAppWidget,HomeWidget
padding|MyApp,HomeWidget,_HomeWidgetState
page_view_navigation|Order,Customer,MyApp,MyHomePage
persistence_files|ColorOptions,GridOptions,ThemeBLOC,GridViewApp,HomeWidget,_HomeWidgetState,ColorDialogWidget,_CustomDialogWidgetState,SaveAsDialogWidget
persistence_shared_preferences|ColorOptions,GridOptions,ThemeBLOC,GridViewApp,HomeWidget,_HomeWidgetState,ColorDialogWidget,_CustomDialogWidgetState,SaveAsDialogWidget
photo_viewer|MyApp,MyHomePage,_MyHomePageState
popup_menu_button|MyApp,HomeWidget,_HomeWidgetState
positioned|MyApp,MyHomePage,_MyHomePageState
responsive_ui|MyApp,MyHomePage
responsive_ui_layout_builder|MyApp,MyHomePage
routes_named|Order,Customer,MyApp,HomePageWidget,CustomerWidget,OrderWidget
routes_named_with_parms|Order,Customer,MyApp,DataContainerWidget,HomeWidget,CustomerWidget,OrderWidget
routes_simple|Order,Customer,MyApp,HomePageWidget,CustomerWidget,OrderWidget
row_main_axis_alignment|RowMainAxisAlignmentApp,HomeWidget
row_with_expanded|RowWithExpandedApp,HomeWidget
scaffold|MyApp,MyHomePage
serialize_manually|Person,MyApp,HomeWidget
serialize_with_generated_code|Person,MyApp,HomeWidget
settings|ListViewListTileApp,HomeWidget,_HomeWidgetState
show_modal_bottom_sheet|Name,NameWidget,NameWidgetState,MyApp,MyHomePage,_MyHomePageState
simple_dialog|MyApp,HomeWidget,_HomeWidgetState
single_child_scroll_view|MyApp,CirclePainter,MyHomePage
snackbar|MyApp,HomePageWidget
spacer|MyApp,HomePageWidget
sqlite_vocabulary|Word,MyApp,DbWidget,HomeWidget,_HomeWidgetState,WordWidget,_WordWidgetState,AddDialogWidget
stack_please_wait|StackPleaseWaitAppWidget,HomeWidget,_HomeWidgetState,PleaseWaitWidget,AppWidget
stateful_widget_flowers|AppWidget,_AppWidgetState,FlowerWidget,_FlowerWidgetState
stateless_widget_rebuild|ThemeModel,_ModelBindingScope,ModelBinding,_ModelBindingState,MyApp,MyHomePage,_MyHomePageState
state_and_ inherited_widget|Car,CarModel,_ModelBindingScope,ModelBinding,_ModelBindingState,MyApp,MyHomePage,CarWidget
state_and_block_with_streams|Customer,Bloc,BlocProvider,CustomerWidget,CustomerAppWidget,CustomerListWidget
state_and_inherited_widget_add|Car,CarsInheritedWidget,MyApp,MyHomePage,CarWidget
state_and_scoped_model|Car,CarListModel,CarSelectionModel,CarAppWidget,CarAppLayoutWidget,CarListWidget,CarWidget
state_and_stateful_widget|MyApp,Car,MyHomePage,_MyHomePageState,CarWidget
table|TableApp,HomeWidget
tabs_simple|MyApp,Tab1,Tab2,Tab3,HomeWidget
text|MyApp,TextBlock,MyHomePage,_MyHomePageState
transform_rotate|MyApp,MyHomePage,_MyHomePageState
yes_no|MyApp,MyHomePage,_MyHomePageState,SelectButton,_SelectButtonState
''';

const _categories = [
  'All',
  'Foundations',
  'Layout',
  'Interaction',
  'Animation',
  'Lists',
  'Navigation',
  'Data',
  'State',
  'Media',
  'Responsive',
];

final _lessons = _buildLessons();

List<Lesson> _buildLessons() {
  final featuredById = {
    for (final lesson in _featuredLessons) lesson.id: lesson
  };
  final lessons = _sectionClasses.trim().split('\n').map((line) {
    final parts = line.split('|');
    final id = parts[0];
    final featured = featuredById[id];
    if (featured != null) return featured;

    final classes = parts[1].split(',');
    final title = _sectionTitle(id);
    final category = _sectionCategory(id);
    return Lesson(
      id: id,
      title: title,
      subtitle: 'Explore $title with the runnable repository example.',
      category: category,
      level: _sectionLevel(id),
      minutes: 8 + id.length % 8,
      icon: _categoryIcon(category),
      classes: classes,
      takeaways: [
        'Explore the $title example and its widget structure.',
        'Review ${classes.take(3).join(', ')} in the source.',
        'Run the example and experiment with one small change.',
      ],
      challenge: 'Modify one of the example classes and observe the UI.',
    );
  }).toList();

  lessons
    ..add(
      const Lesson(
        id: 'guided-first-screen',
        title: 'Build your first Flutter screen',
        subtitle: 'Put the fundamentals together in a tiny screen.',
        category: 'Foundations',
        level: 'Beginner',
        minutes: 8,
        icon: Icons.waving_hand_rounded,
        classes: ['MyApp', 'MyHomePage', 'CarWidget'],
        takeaways: [
          'Use MaterialApp to set up the app and its theme.',
          'Compose a screen with Scaffold, Text, and layout widgets.',
          'Keep a widget focused on one clear job.',
        ],
        challenge: 'Add a subtitle and an icon to your first screen.',
      ),
    )
    ..add(
      const Lesson(
        id: 'guided-state-management',
        title: 'Manage shared app state',
        subtitle:
            'See ChangeNotifier state management at work in Widget Trail.',
        category: 'State',
        level: 'Intermediate',
        minutes: 12,
        icon: Icons.account_tree_rounded,
        classes: ['TrailStore', 'TrailStoreScope', 'WidgetTrailApp'],
        takeaways: [
          'Keep bookmarks, progress, and filters in a ChangeNotifier store.',
          'Publish state changes with notifyListeners.',
          'Share state through an InheritedNotifier scope.',
        ],
        challenge:
            'Add a new property to TrailStore and display it in a screen.',
      ),
    );
  return lessons;
}

String _sectionTitle(String id) {
  const overrides = {
    'dismissable': 'Dismissible List Items',
    'first_stateful': 'State That Changes',
    'first_stateless': 'Your first screen',
    'http_employees': 'Fetch Employee Data',
    'sqlite_vocabulary': 'Keep Data on Device',
    'state_and_ inherited_widget': 'State and Inherited Widget',
  };
  final override = overrides[id];
  if (override != null) return override;
  return id
      .replaceAll('_', ' ')
      .split(' ')
      .where((word) => word.isNotEmpty)
      .map((word) => word[0].toUpperCase() + word.substring(1))
      .join(' ');
}

String _sectionCategory(String id) {
  if (id.startsWith('animated_') || id == 'transform_rotate') {
    return 'Animation';
  }
  if (id.contains('list') || id.contains('grid') || id == 'dismissable') {
    return 'Lists';
  }
  if (id.startsWith('routes_') ||
      id.contains('navigation') ||
      id == 'tabs_simple') {
    return 'Navigation';
  }
  if (id.contains('serialize') ||
      id.contains('deserialize') ||
      id.contains('persistence') ||
      id.contains('future') ||
      id.contains('http') ||
      id.contains('sqlite') ||
      id.contains('intl') ||
      id.contains('isolate') ||
      id == 'yes_no') {
    return 'Data';
  }
  if (id.contains('state') ||
      id.contains('global_key') ||
      id.contains('scoped') ||
      id == 'mixins' ||
      id == 'nested_builders') {
    return 'State';
  }
  if (id.contains('responsive')) return 'Responsive';
  if (id.contains('image') || id == 'photo_viewer') return 'Media';
  if (id.contains('dialog') ||
      id.contains('button') ||
      id == 'gesture_app' ||
      id == 'inkwell' ||
      id == 'snackbar' ||
      id == 'popup_menu_button' ||
      id == 'form_details' ||
      id == 'show_modal_bottom_sheet') {
    return 'Interaction';
  }
  if (id.contains('row') ||
      id.contains('column') ||
      id == 'box_decoration' ||
      id == 'container' ||
      id == 'constrained_box' ||
      id == 'expanded' ||
      id == 'flex' ||
      id == 'flexible' ||
      id == 'padding' ||
      id == 'positioned' ||
      id == 'spacer' ||
      id == 'single_child_scroll_view' ||
      id == 'stack_please_wait' ||
      id == 'table' ||
      id == 'cards') {
    return 'Layout';
  }
  return 'Foundations';
}

String _sectionLevel(String id) {
  if (id.contains('sqlite') ||
      id.contains('isolate') ||
      id.contains('generated_code') ||
      id.contains('scoped_model')) {
    return 'Advanced';
  }
  return _sectionCategory(id) == 'Foundations' ||
          _sectionCategory(id) == 'Layout'
      ? 'Beginner'
      : 'Intermediate';
}

IconData _categoryIcon(String category) {
  return switch (category) {
    'Layout' => Icons.view_quilt_rounded,
    'Interaction' => Icons.touch_app_rounded,
    'Animation' => Icons.auto_awesome_rounded,
    'Lists' => Icons.view_list_rounded,
    'Navigation' => Icons.alt_route_rounded,
    'Data' => Icons.storage_rounded,
    'State' => Icons.account_tree_rounded,
    'Media' => Icons.image_rounded,
    'Responsive' => Icons.devices_rounded,
    _ => Icons.widgets_rounded,
  };
}

class TrailStore extends ChangeNotifier {
  String category = 'All';
  String query = '';
  final Set<String> bookmarks = {};
  final Set<String> completed = {};

  List<Lesson> get allLessons => List.unmodifiable(_lessons);

  List<Lesson> get visibleLessons => _lessons.where((lesson) {
        final matchesCategory =
            category == 'All' || lesson.category == category;
        final search = query.trim().toLowerCase();
        final matchesSearch = search.isEmpty ||
            lesson.title.toLowerCase().contains(search) ||
            lesson.subtitle.toLowerCase().contains(search) ||
            lesson.category.toLowerCase().contains(search) ||
            lesson.id.toLowerCase().contains(search) ||
            lesson.classes.any((name) => name.toLowerCase().contains(search));
        return matchesCategory && matchesSearch;
      }).toList();

  List<Lesson> get savedLessons =>
      _lessons.where((lesson) => bookmarks.contains(lesson.id)).toList();

  Lesson get nextLesson => _lessons.firstWhere(
        (lesson) => !completed.contains(lesson.id),
        orElse: () => _lessons.first,
      );

  void setCategory(String value) {
    if (category == value) return;
    category = value;
    notifyListeners();
  }

  void setQuery(String value) {
    if (query == value) return;
    query = value;
    notifyListeners();
  }

  void toggleBookmark(Lesson lesson) {
    if (!bookmarks.add(lesson.id)) bookmarks.remove(lesson.id);
    notifyListeners();
  }

  void toggleComplete(Lesson lesson) {
    if (!completed.add(lesson.id)) completed.remove(lesson.id);
    notifyListeners();
  }
}

class TrailStoreScope extends InheritedNotifier<TrailStore> {
  const TrailStoreScope({
    super.key,
    required TrailStore store,
    required super.child,
  }) : super(notifier: store);

  static TrailStore of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<TrailStoreScope>();
    assert(scope != null, 'TrailStoreScope is missing from the widget tree.');
    return scope!.notifier!;
  }
}

class LessonSource {
  const LessonSource({required this.path, required this.code});

  final String path;
  final String code;
}

class LessonSourceRepository {
  const LessonSourceRepository();

  static Future<Map<String, dynamic>>? _manifest;
  static final Map<String, Future<List<LessonSource>>> _cache = {};

  Future<List<LessonSource>> loadFor(Lesson lesson) {
    return _cache.putIfAbsent(lesson.id, () async {
      final manifest = await (_manifest ??= rootBundle
          .loadString('assets/lesson_sources/manifest.json')
          .then((contents) {
        final decoded = jsonDecode(contents);
        if (decoded is! Map<String, dynamic>) {
          throw const FormatException('Lesson source manifest is invalid.');
        }
        return decoded;
      }));
      final entries = manifest[lesson.id];
      if (entries is! List) {
        throw StateError('No source files are registered for ${lesson.id}.');
      }

      final sources = await Future.wait(entries.map((entry) async {
        if (entry is! Map<String, dynamic>) {
          throw const FormatException('Lesson source entry is invalid.');
        }
        final asset = entry['asset'];
        final sourcePath = entry['source'];
        if (asset is! String || sourcePath is! String) {
          throw const FormatException('Lesson source entry is incomplete.');
        }
        return LessonSource(
          path: sourcePath,
          code: await rootBundle.loadString(asset),
        );
      }));
      if (sources.isEmpty) {
        throw StateError('No Dart source files were found for ${lesson.id}.');
      }
      return sources;
    });
  }
}

class TrailHome extends StatefulWidget {
  const TrailHome({super.key});

  @override
  State<TrailHome> createState() => _TrailHomeState();
}

class _TrailHomeState extends State<TrailHome> {
  int _tabIndex = 0;
  TrailStore get _store => TrailStoreScope.of(context);
  String get _category => _store.category;
  Set<String> get _bookmarks => _store.bookmarks;
  Set<String> get _completed => _store.completed;
  List<Lesson> get _visibleLessons => _store.visibleLessons;

  void _openLesson(Lesson lesson) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => LessonPage(
          lesson: lesson,
          isBookmarked: _bookmarks.contains(lesson.id),
          isComplete: _completed.contains(lesson.id),
          onBookmark: () => _store.toggleBookmark(lesson),
          onComplete: () => _store.toggleComplete(lesson),
        ),
      ),
    );
  }

  void _toggleBookmark(Lesson lesson) {
    _store.toggleBookmark(lesson);
  }

  void _selectTab(int index) {
    setState(() {
      _tabIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _homePage(),
      _libraryPage(),
      _savedPage(),
      _progressPage(),
    ];

    return Scaffold(
      body: SafeArea(child: IndexedStack(index: _tabIndex, children: pages)),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tabIndex,
        onDestinationSelected: _selectTab,
        backgroundColor: Colors.white,
        indicatorColor: _brand.withValues(alpha: 0.12),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book_rounded),
            label: 'Learn',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_border_rounded),
            selectedIcon: Icon(Icons.bookmark_rounded),
            label: 'Saved',
          ),
          NavigationDestination(
            icon: Icon(Icons.insights_outlined),
            selectedIcon: Icon(Icons.insights_rounded),
            label: 'Progress',
          ),
        ],
      ),
    );
  }

  Widget _homePage() {
    final nextLesson = _store.nextLesson;

    return CustomScrollView(
      key: const PageStorageKey('home'),
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 18, 22, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _topBar(),
                const SizedBox(height: 27),
                Text(
                  'A little Flutter,\\na lot of progress.',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontSize: 32,
                        height: 1.08,
                      ),
                ),
                const SizedBox(height: 9),
                Text(
                  'Explore all ${_lessons.length} sections from the example projects.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 24),
                _continueCard(nextLesson),
                const SizedBox(height: 26),
                _sectionHeading(
                  'Pick up a new skill',
                  trailing: TextButton(
                    onPressed: () => _selectTab(1),
                    child: const Text('All lessons'),
                  ),
                ),
                const SizedBox(height: 11),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          sliver: SliverList.separated(
            itemCount: _lessons.take(4).length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final lesson = _lessons[index];
              return LessonTile(
                lesson: lesson,
                isBookmarked: _bookmarks.contains(lesson.id),
                isComplete: _completed.contains(lesson.id),
                onTap: () => _openLesson(lesson),
                onBookmark: () => _toggleBookmark(lesson),
              );
            },
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 25, 22, 30),
            child: _resourceNote(),
          ),
        ),
      ],
    );
  }

  Widget _libraryPage() {
    final lessons = _visibleLessons;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(22, 23, 22, 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _topBar(),
              const SizedBox(height: 24),
              Text('Explore lessons',
                  style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 6),
              Text(
                '${_lessons.length} lessons covering every example project and its classes.',
              ),
              const SizedBox(height: 18),
              TextField(
                key: const Key('lesson-search'),
                onChanged: _store.setQuery,
                decoration: InputDecoration(
                  hintText: 'Search lessons',
                  prefixIcon: const Icon(Icons.search_rounded),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
              const SizedBox(height: 13),
              SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _categories.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final category = _categories[index];
                    return ChoiceChip(
                      label: Text(category),
                      selected: category == _category,
                      onSelected: (_) => _store.setCategory(category),
                      selectedColor: _brand.withValues(alpha: 0.13),
                      labelStyle: TextStyle(
                        color: category == _category ? _brand : _muted,
                        fontWeight: FontWeight.w600,
                      ),
                      side: BorderSide(
                        color: category == _category
                            ? _brand.withValues(alpha: 0.2)
                            : const Color(0xFFE7E9E3),
                      ),
                      showCheckmark: false,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: lessons.isEmpty
              ? const Center(
                  child: Text('No lessons match that search. Try another.'),
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(22, 2, 22, 20),
                  itemCount: lessons.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final lesson = lessons[index];
                    return LessonTile(
                      lesson: lesson,
                      isBookmarked: _bookmarks.contains(lesson.id),
                      isComplete: _completed.contains(lesson.id),
                      onTap: () => _openLesson(lesson),
                      onBookmark: () => _toggleBookmark(lesson),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _savedPage() {
    final saved = _store.savedLessons;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(22, 23, 22, 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _topBar(),
              const SizedBox(height: 24),
              Text('Your saved lessons',
                  style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 6),
              const Text('Keep useful lessons close for another day.'),
            ],
          ),
        ),
        Expanded(
          child: saved.isEmpty
              ? _emptyState(
                  icon: Icons.bookmark_add_outlined,
                  title: 'A place for your favorites',
                  message:
                      'Save a lesson with the bookmark icon and it will show up here.',
                  buttonLabel: 'Browse lessons',
                  onPressed: () => _selectTab(1),
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(22, 0, 22, 24),
                  itemCount: saved.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final lesson = saved[index];
                    return LessonTile(
                      lesson: lesson,
                      isBookmarked: true,
                      isComplete: _completed.contains(lesson.id),
                      onTap: () => _openLesson(lesson),
                      onBookmark: () => _toggleBookmark(lesson),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _progressPage() {
    final progress = _completed.length / _lessons.length;
    return ListView(
      padding: const EdgeInsets.fromLTRB(22, 23, 22, 30),
      children: [
        _topBar(),
        const SizedBox(height: 24),
        Text('Your progress',
            style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 6),
        const Text('Every lesson is one more step along the trail.'),
        const SizedBox(height: 22),
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: _brand,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.terrain_rounded, color: Colors.white, size: 30),
              const SizedBox(height: 18),
              Text(
                '${_completed.length} of ${_lessons.length} lessons complete',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 8,
                  backgroundColor: Colors.white.withValues(alpha: 0.24),
                  valueColor:
                      const AlwaysStoppedAnimation<Color>(Color(0xFFDCEB9D)),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                '${(progress * 100).round()}% of your learning path',
                style: TextStyle(color: Colors.white.withValues(alpha: 0.85)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 25),
        _sectionHeading('Your learning path'),
        const SizedBox(height: 10),
        ..._lessons.map(
          (lesson) => Padding(
            padding: const EdgeInsets.only(bottom: 9),
            child: LessonTile(
              lesson: lesson,
              isBookmarked: _bookmarks.contains(lesson.id),
              isComplete: _completed.contains(lesson.id),
              onTap: () => _openLesson(lesson),
              onBookmark: () => _toggleBookmark(lesson),
            ),
          ),
        ),
      ],
    );
  }

  Widget _topBar() {
    return Row(
      children: [
        const TrailLogo(size: 42),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Widget Trail',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const Text(
              'LEARN FLUTTER, ONE STEP AT A TIME',
              style: TextStyle(
                color: _muted,
                fontSize: 9,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
              ),
            ),
          ],
        ),
        const Spacer(),
        IconButton(
          tooltip: 'Search lessons',
          onPressed: () => _selectTab(1),
          icon: const Icon(Icons.search_rounded),
        ),
        CircleAvatar(
          radius: 19,
          backgroundColor: const Color(0xFFE3EBD9),
          child:
              Icon(Icons.person_rounded, color: _brand.withValues(alpha: 0.9)),
        ),
      ],
    );
  }

  Widget _continueCard(Lesson lesson) {
    final completedCount = _completed.length;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFE9EFE3),
        borderRadius: BorderRadius.circular(23),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.near_me_rounded, color: _brand, size: 18),
              const SizedBox(width: 7),
              Text(
                completedCount == 0 ? 'YOUR LEARNING PATH' : 'KEEP IT GOING',
                style: const TextStyle(
                  color: _brand,
                  fontSize: 11,
                  letterSpacing: 1,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Spacer(),
              Text(
                '${_lessons.length} short lessons',
                style: const TextStyle(color: _muted, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 17),
          Text(lesson.title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 5),
          Text(lesson.subtitle),
          const SizedBox(height: 17),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: () => _openLesson(lesson),
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: Text(_completed.contains(lesson.id)
                      ? 'Start again'
                      : 'Continue learning'),
                  style: FilledButton.styleFrom(
                    backgroundColor: _brand,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                  ),
                ),
              ),
              const SizedBox(width: 13),
              Text(
                '${_completed.length}/${_lessons.length}',
                style: const TextStyle(
                  color: _brand,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _sectionHeading(String title, {Widget? trailing}) {
    return Row(
      children: [
        Expanded(
            child: Text(title, style: Theme.of(context).textTheme.titleLarge)),
        if (trailing != null) trailing,
      ],
    );
  }

  Widget _resourceNote() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE9EBE5)),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.code_rounded, color: _brand),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'Made from the examples in this repository. Open a lesson to find its source folder.',
            ),
          ),
        ],
      ),
    );
  }

  Widget _emptyState({
    required IconData icon,
    required String title,
    required String message,
    required String buttonLabel,
    required VoidCallback onPressed,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 46, color: _brand),
            const SizedBox(height: 14),
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 7),
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 18),
            OutlinedButton(
              onPressed: onPressed,
              child: Text(buttonLabel),
            ),
          ],
        ),
      ),
    );
  }
}

class TrailLogo extends StatelessWidget {
  const TrailLogo({super.key, this.size = 46});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: _brand,
        borderRadius: BorderRadius.circular(size * 0.31),
      ),
      child: Icon(
        Icons.route_rounded,
        color: Colors.white,
        size: size * 0.58,
      ),
    );
  }
}

class LessonTile extends StatelessWidget {
  const LessonTile({
    super.key,
    required this.lesson,
    required this.isBookmarked,
    required this.isComplete,
    required this.onTap,
    required this.onBookmark,
  });

  final Lesson lesson;
  final bool isBookmarked;
  final bool isComplete;
  final VoidCallback onTap;
  final VoidCallback onBookmark;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 13, 7, 13),
          child: Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: const Color(0xFFE9EFE3),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(lesson.icon, color: _brand),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            lesson.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                        if (isComplete)
                          const Padding(
                            padding: EdgeInsets.only(left: 5),
                            child: Icon(Icons.check_circle_rounded,
                                size: 17, color: _brand),
                          ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      lesson.subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: _muted,
                          ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      '${lesson.category}  ·  ${lesson.minutes} min',
                      style: const TextStyle(
                        color: _brand,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: isBookmarked ? 'Remove bookmark' : 'Save lesson',
                onPressed: onBookmark,
                icon: Icon(
                  isBookmarked
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_border_rounded,
                  color: isBookmarked ? _brand : _muted,
                  size: 21,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class LessonPage extends StatefulWidget {
  const LessonPage({
    super.key,
    required this.lesson,
    required this.isBookmarked,
    required this.isComplete,
    required this.onBookmark,
    required this.onComplete,
  });

  final Lesson lesson;
  final bool isBookmarked;
  final bool isComplete;
  final VoidCallback onBookmark;
  final VoidCallback onComplete;

  @override
  State<LessonPage> createState() => _LessonPageState();
}

class _LessonPageState extends State<LessonPage> {
  late bool _isBookmarked;
  late bool _isComplete;

  @override
  void initState() {
    super.initState();
    _isBookmarked = widget.isBookmarked;
    _isComplete = widget.isComplete;
  }

  void _toggleBookmark() {
    setState(() => _isBookmarked = !_isBookmarked);
    widget.onBookmark();
  }

  void _toggleComplete() {
    setState(() => _isComplete = !_isComplete);
    widget.onComplete();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: _canvas,
        title: const Text('Lesson'),
        actions: [
          IconButton(
            tooltip: _isBookmarked ? 'Remove bookmark' : 'Save lesson',
            onPressed: _toggleBookmark,
            icon: Icon(
              _isBookmarked
                  ? Icons.bookmark_rounded
                  : Icons.bookmark_border_rounded,
              color: _isBookmarked ? _brand : null,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(22, 10, 22, 30),
        children: [
          Container(
            width: 62,
            height: 62,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFFE9EFE3),
              borderRadius: BorderRadius.circular(19),
            ),
            child: Icon(widget.lesson.icon, color: _brand, size: 32),
          ),
          const SizedBox(height: 18),
          Text(widget.lesson.title,
              style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 8),
          Text(widget.lesson.subtitle),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _infoChip(widget.lesson.category),
              _infoChip(widget.lesson.level),
              _infoChip('${widget.lesson.minutes} min'),
            ],
          ),
          const SizedBox(height: 25),
          Text('What you’ll learn',
              style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          ...widget.lesson.takeaways.map(
            (point) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.check_circle_rounded,
                      size: 20, color: _brand),
                  const SizedBox(width: 10),
                  Expanded(child: Text(point)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 13),
          Container(
            padding: const EdgeInsets.all(17),
            decoration: BoxDecoration(
              color: const Color(0xFFE9EFE3),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'TRY IT YOURSELF',
                  style: TextStyle(
                    color: _brand,
                    fontSize: 11,
                    letterSpacing: 0.8,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 7),
                Text(widget.lesson.challenge,
                    style: Theme.of(context).textTheme.titleMedium),
              ],
            ),
          ),
          const SizedBox(height: 27),
          LessonCodeSection(lesson: widget.lesson),
          const SizedBox(height: 25),
          FilledButton.icon(
            onPressed: _toggleComplete,
            icon: Icon(_isComplete
                ? Icons.check_circle_outline_rounded
                : Icons.flag_rounded),
            label: Text(_isComplete ? 'Mark as not finished' : 'Mark complete'),
            style: FilledButton.styleFrom(
              backgroundColor: _brand,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 15),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: _brand,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class LessonCodeSection extends StatefulWidget {
  const LessonCodeSection({super.key, required this.lesson});

  final Lesson lesson;

  @override
  State<LessonCodeSection> createState() => _LessonCodeSectionState();
}

class _LessonCodeSectionState extends State<LessonCodeSection> {
  late Future<List<LessonSource>> _sources;

  @override
  void initState() {
    super.initState();
    _loadSources();
  }

  @override
  void didUpdateWidget(covariant LessonCodeSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.lesson.id != widget.lesson.id) {
      _loadSources();
    }
  }

  void _loadSources() {
    _sources = const LessonSourceRepository().loadFor(widget.lesson);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Example code', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 5),
        const Text('Open a file to read and select its source code.'),
        const SizedBox(height: 10),
        FutureBuilder<List<LessonSource>>(
          future: _sources,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Padding(
                padding: EdgeInsets.all(18),
                child: Center(child: CircularProgressIndicator()),
              );
            }
            if (snapshot.hasError) {
              return Text(
                'Could not load this lesson source: ${snapshot.error}',
                style: const TextStyle(color: Colors.red),
              );
            }
            final sources = snapshot.data;
            if (sources == null || sources.isEmpty) {
              return const Text(
                  'No source files are available for this lesson.');
            }

            return Column(
              children: [
                for (var index = 0; index < sources.length; index++)
                  _sourceFileTile(sources[index], index == 0),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _sourceFileTile(LessonSource source, bool initiallyExpanded) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        key: PageStorageKey('${widget.lesson.id}-${source.path}'),
        initiallyExpanded: initiallyExpanded,
        tilePadding: const EdgeInsets.symmetric(horizontal: 14),
        title: Text(
          source.path,
          style: const TextStyle(
            fontFamily: 'monospace',
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
        subtitle: Text('${source.code.split('\n').length} lines'),
        children: [
          Container(
            color: const Color(0xFF202923),
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 360),
              child: Scrollbar(
                child: SingleChildScrollView(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: SelectableText(
                      source.code,
                      style: const TextStyle(
                        color: Colors.white,
                        fontFamily: 'monospace',
                        fontSize: 12,
                        height: 1.5,
                      ),
                      textWidthBasis: TextWidthBasis.longestLine,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: () => _copySource(source),
              icon: const Icon(Icons.copy_rounded, size: 17),
              label: const Text('Copy code'),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _copySource(LessonSource source) async {
    await Clipboard.setData(ClipboardData(text: source.code));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Copied ${source.path}')),
    );
  }
}
