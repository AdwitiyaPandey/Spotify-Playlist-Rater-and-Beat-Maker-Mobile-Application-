import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spotify_playlist_rater/main.dart';
import 'package:spotify_playlist_rater/pages/dashboard_page.dart';
import 'package:spotify_playlist_rater/pages/login_page.dart';
import 'package:spotify_playlist_rater/pages/signup_page.dart';

void main() {
  testWidgets('app uses Space Mono as its global font', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.theme?.textTheme.bodyMedium?.fontFamily, 'SpaceMono');
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
  });

  testWidgets('dashboard shows analytics for the Analytic tab', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: DashboardPage()));

    expect(find.text('Playlist Analysis'), findsOneWidget);

    await tester.tap(find.text('Discover'));
    await tester.pump();
    expect(find.text('Playlist Analysis'), findsNothing);
    expect(find.text('Discover Playlists'), findsOneWidget);
    expect(find.text('Submit'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'focus');
    await tester.tap(find.text('Clear'));
    expect(
      tester.widget<TextField>(find.byType(TextField)).controller!.text,
      '',
    );

    await tester.tap(find.text('Analytic'));
    await tester.pump();
    expect(find.text('Playlist Analysis'), findsOneWidget);
  });

  testWidgets('login page displays the reference sign-in layout', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: LoginPage()));

    expect(find.text('Loopxora'), findsOneWidget);
    expect(
      find.text('Rate your playlist and improve your sound'),
      findsOneWidget,
    );
    expect(find.text('Login with Spotify'), findsOneWidget);
    expect(find.text('Email / username'), findsOneWidget);
    expect(find.text('Remember me'), findsOneWidget);
    expect(find.text('Forgot Password?'), findsOneWidget);
    expect(find.text('Sign In with Email'), findsOneWidget);
    expect(find.text('Register Here'), findsOneWidget);
  });

  testWidgets('login page reports empty credentials', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: LoginPage()));

    await tester.enterText(find.byType(TextField).first, '');
    await tester.enterText(find.byType(TextField).last, '');

    final signInButton = find.text('Sign In with Email');
    await tester.ensureVisible(signInButton);
    await tester.tap(signInButton);
    await tester.pumpAndSettle();

    expect(find.text('Enter your email and password.'), findsOneWidget);
  });

  testWidgets('signup page matches the Loopxora auth style', (
    WidgetTester tester,
  ) async {
    var signInTapped = false;
    await tester.pumpWidget(
      MaterialApp(home: SignupPage(onSignIn: () => signInTapped = true)),
    );

    expect(find.text('Loopxora'), findsOneWidget);
    expect(find.text('Sign up with Spotify'), findsOneWidget);
    expect(find.byType(TextFormField), findsNWidgets(4));
    expect(find.text('Create Account'), findsOneWidget);

    final signInLink = find.text('Sign In');
    await tester.ensureVisible(signInLink);
    await tester.tap(signInLink);
    expect(signInTapped, isTrue);
  });

  testWidgets('successful sign-in opens the dashboard bottom navigation', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: LoginPage()));

    await tester.enterText(find.byType(TextField).first, 'Adwi');
    await tester.enterText(find.byType(TextField).last, '123456');
    await tester.tap(find.text('Sign In with Email'));
    await tester.pumpAndSettle();

    expect(find.byType(BottomNavigationBar), findsOneWidget);
    expect(find.text('Analytic'), findsOneWidget);
  });
}
