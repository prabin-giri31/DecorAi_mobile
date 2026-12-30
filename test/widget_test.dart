import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:room_vision/main.dart';
import 'package:room_vision/pages/dashboard_page.dart';
import 'package:room_vision/widgets/bottom_navigation.dart';
import 'package:room_vision/widgets/decorai_components.dart';

Future<void> _startOnboarding(WidgetTester tester) async {
  await tester.pumpWidget(const DecorAI());
  await tester.pump(const Duration(seconds: 1));
  await tester.pumpAndSettle();
}

Future<void> _advanceToLogin(WidgetTester tester) async {
  await _startOnboarding(tester);
  await tester.tap(find.text('Next'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Next'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Get Started'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('splash, onboarding, signup, and dashboard flow works', (
    tester,
  ) async {
    await tester.pumpWidget(const DecorAI());
    expect(find.text('DecorAI'), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.text('Beautiful Home Starts Here'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Visualize Before You Buy'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('AI Recommendations'), findsOneWidget);

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome Back'), findsOneWidget);

    await tester.ensureVisible(find.text('Sign Up'));
    await tester.tap(find.text('Sign Up'));
    await tester.pumpAndSettle();
    expect(find.text('Create Account'), findsOneWidget);

    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), 'Decor AI User');
    await tester.enterText(fields.at(1), 'user@example.com');
    await tester.enterText(fields.at(2), 'password123');
    await tester.enterText(fields.at(3), 'password123');

    await tester.ensureVisible(find.text('Sign Up  →'));
    await tester.tap(find.text('Sign Up  →'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome back,'), findsOneWidget);
  });

  testWidgets('valid login opens the dashboard', (tester) async {
    await _advanceToLogin(tester);

    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), 'user@example.com');
    await tester.enterText(fields.at(1), 'password123');
    await tester.ensureVisible(find.text('Log In  →'));
    await tester.tap(find.text('Log In  →'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome to DecorAI'), findsOneWidget);
  });

  testWidgets('dashboard navigation opens all five sections', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: DashboardPage(customerName: 'Asha')),
    );
    expect(find.text('Welcome back,'), findsOneWidget);
    expect(find.text('Asha'), findsOneWidget);

    final navigation = find.byType(NavigationBar);
    await tester.tap(
      find.descendant(of: navigation, matching: find.text('Explore')),
    );
    await tester.pumpAndSettle();
    expect(
      find.text('Find textiles and finishing touches for your home.'),
      findsOneWidget,
    );

    await tester.tap(
      find.descendant(of: navigation, matching: find.text('Design Room')),
    );
    await tester.pumpAndSettle();
    expect(find.text('Room visualization is not connected'), findsOneWidget);

    await tester.tap(
      find.descendant(of: navigation, matching: find.text('Wishlist')),
    );
    await tester.pumpAndSettle();
    expect(find.text('Your wishlist is waiting'), findsOneWidget);

    await tester.tap(
      find.descendant(of: navigation, matching: find.text('Profile')),
    );
    await tester.pumpAndSettle();
    expect(find.text('Asha'), findsOneWidget);

    await tester.tap(
      find.descendant(of: navigation, matching: find.text('Home')),
    );
    await tester.pumpAndSettle();
    expect(find.text('Shop by category'), findsOneWidget);
  });

  testWidgets('dashboard shell and search persist across tab selection', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: DashboardPage()));

    expect(find.byType(IndexedStack), findsOneWidget);
    expect(find.text('Shop by category'), findsOneWidget);
    final navigation = find.byType(NavigationBar);
    expect(tester.widget<NavigationBar>(navigation).selectedIndex, 0);
    await tester.enterText(find.byType(TextField).first, 'bedsheet');
    await tester.pumpAndSettle();

    await tester.tap(
      find.descendant(of: navigation, matching: find.text('Explore')),
    );
    await tester.pumpAndSettle();

    expect(find.text('Shop by category'), findsNothing);
    expect(
      find.text('Find textiles and finishing touches for your home.'),
      findsOneWidget,
    );
    expect(
      tester.widget<TextField>(find.byType(TextField).first).controller?.text,
      'bedsheet',
    );
    expect(find.byType(BottomNavigation), findsOneWidget);
    expect(tester.widget<NavigationBar>(navigation).selectedIndex, 1);

    await tester.tap(
      find.descendant(of: navigation, matching: find.text('Home')),
    );
    await tester.pumpAndSettle();
    expect(find.text('Shop by category'), findsOneWidget);
    expect(
      tester.widget<TextField>(find.byType(TextField).first).controller?.text,
      'bedsheet',
    );
  });

  testWidgets('category browsing, product details and wishlist work', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: DashboardPage()));

    final navigation = find.byType(NavigationBar);
    await tester.tap(
      find.descendant(of: navigation, matching: find.text('Explore')),
    );
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'bedsheet');
    await tester.pumpAndSettle();
    expect(find.text('Soft Cotton Bedsheet Set'), findsOneWidget);
    await tester.enterText(find.byType(TextField), '');
    await tester.pumpAndSettle();

    await tester.tap(
      find.descendant(of: navigation, matching: find.text('Home')),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Galaicha').first);
    await tester.pumpAndSettle();
    expect(find.text('Traditional Pattern Galaicha'), findsOneWidget);

    await tester.tap(find.text('Traditional Pattern Galaicha'));
    await tester.pumpAndSettle();
    expect(
      find.text(
        'A richly patterned galaicha inspired by traditional Nepali home textiles.',
      ),
      findsOneWidget,
    );
    await tester.tap(find.text('Add to wishlist'));
    await tester.pumpAndSettle();

    await tester.tap(
      find.descendant(of: navigation, matching: find.text('Wishlist')),
    );
    await tester.pumpAndSettle();
    expect(find.text('Traditional Pattern Galaicha'), findsOneWidget);
    expect(find.text('NPR 5,600'), findsOneWidget);
  });

  testWidgets('dashboard stays usable at a narrow mobile width', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: DashboardPage()));
    expect(tester.takeException(), isNull);

    final navigation = find.byType(NavigationBar);
    final sections = [
      (Icons.explore_outlined, 1),
      (Icons.weekend_outlined, 2),
      (Icons.favorite_border_rounded, 3),
      (Icons.person_outline_rounded, 4),
      (Icons.home_outlined, 0),
    ];
    for (final (icon, expectedIndex) in sections) {
      await tester.tap(
        find.descendant(of: navigation, matching: find.byIcon(icon)),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(
        tester.widget<NavigationBar>(navigation).selectedIndex,
        expectedIndex,
      );
    }
  });

  testWidgets('remote dashboard images show a themed fallback on failure', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: DecorNetworkImage(
          url: 'https://example.invalid/missing.jpg',
          fallbackImageAsset: 'assets/images/onboarding1.jpg',
          width: 120,
          height: 80,
          fit: BoxFit.cover,
        ),
      ),
    );
    await tester.pumpAndSettle();

    final fallbackImage = tester.widget<Image>(
      find.byWidgetPredicate(
        (widget) => widget is Image && widget.image is AssetImage,
      ),
    );
    expect(fallbackImage.image, isA<AssetImage>());
    expect(
      (fallbackImage.image as AssetImage).assetName,
      'assets/images/onboarding1.jpg',
    );
  });
}
