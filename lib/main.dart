// ============================================================
// FLUTTER go_router ASSIGNMENT — WEEK 2
// ============================================================
// This single file wires together ALL exercises:
//   • Exercise 1  — Basic go_router setup (3 routes)
//   • Exercise 2  — Path parameters & query strings
//   • Exercise 3  — Route guards (auth redirect)
//   • Challenge 1 — ShellRoute persistent bottom nav
//   • Challenge 2 — Reactive auth with refreshListenable
// ============================================================

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// ── Screens used in Exercise 1 (basic routes) ──────────────
import './screens/home.dart';
import './screens/about.dart';
import './screens/contact.dart';

// ── Screens used in Exercise 2 (path params / query) ───────
import './screens/product_list.dart';
import './screens/product_detail.dart';
import './screens/search.dart';

// ── Screens used in Exercise 3 (route guards) ──────────────
import './screens/login.dart';
import './screens/dashboard.dart';

// ── Screens used in Challenge 1 (ShellRoute / bottom nav) ──
import './screens/shell_home.dart';
import './screens/explore.dart';
import './screens/profile.dart';
import './screens/article_detail.dart';

// ── Shell widget (persistent bottom navigation bar) ─────────
import './screens/shell_scaffold.dart';

// ── AuthService used in Exercise 3 AND Challenge 2 ─────────
import './services/auth_service.dart';

// ────────────────────────────────────────────────────────────
// ENTRY POINT
// ────────────────────────────────────────────────────────────
void main() {
  // runApp() kicks off the Flutter framework and attaches
  // our root widget to the screen.
  runApp(const MyApp());
}

// ────────────────────────────────────────────────────────────
// EXERCISE 1 — Basic go_router setup
// ────────────────────────────────────────────────────────────
// We declare ONE GoRouter instance at the top level so it is
// accessible across the whole app without rebuilding.
//
// GoRouter is the officially recommended Flutter routing
// package. It replaces Navigator.push() and named routes with
// a clean, declarative API where ALL routes live in one place.
// ────────────────────────────────────────────────────────────

// We create a single shared AuthService instance here so both
// the router (redirect / refreshListenable) and our screens
// can reference the exact same object.
final AuthService _authService = AuthService();

final GoRouter _router = GoRouter(
  // ── initialLocation ──────────────────────────────────────
  // The path that loads when the app first opens.
  // '/' means "start at the root / home screen".
  initialLocation: '/',

  // ── CHALLENGE 2 — refreshListenable ──────────────────────
  // refreshListenable tells the router to re-run the redirect
  // callback whenever AuthService calls notifyListeners().
  // This means: user logs out → AuthService.notifyListeners()
  // → router automatically redirects to /login. No extra code
  // needed in the screen widgets!
  //
  // AuthService must extend ChangeNotifier for this to work.
  refreshListenable: _authService,

  // ── EXERCISE 3 — Route guard (redirect callback) ─────────
  // redirect runs BEFORE every navigation attempt.
  // Return a route string  → user is sent there instead.
  // Return null            → navigation proceeds normally.
  //
  // Rule 1: Not logged in and NOT going to /login → /login
  // Rule 2: Already logged in but going to /login → / (home)
  // Rule 3: Everything else → allow through (return null)
  redirect: (BuildContext context, GoRouterState state) {
    final bool loggedIn = _authService.isLoggedIn;

    // state.matchedLocation gives us the path being visited,
    // e.g. '/login', '/dashboard', '/product/3'
    final bool goingToLogin = state.matchedLocation == '/login';

    // Rule 1 — protect every screen from unauthenticated users
    if (!loggedIn && !goingToLogin) return '/login';

    // Rule 2 — avoid showing the login page to logged-in users
    if (loggedIn && goingToLogin) return '/';

    // Rule 3 — no redirect needed, let the navigation happen
    return null;
  },

  // ── routes ───────────────────────────────────────────────
  // All routes are listed here in one place. This is what
  // "declarative routing" means — the structure of the app
  // is declared as data, not scattered across push() calls.
  routes: [
    // ========================================================
    // EXERCISE 1 — Three basic routes: /, /about, /contact
    // ========================================================

    // The root route — renders HomeScreen when path is '/'
    GoRoute(
      path: '/',
      // builder receives BuildContext and GoRouterState.
      // We ignore state here because this screen needs no
      // parameters.
      builder: (context, state) => const HomeScreen(),
    ),

    // /about route — renders AboutScreen
    GoRoute(
      path: '/about',
      builder: (context, state) => const AboutScreen(),
    ),

    // /contact route — renders ContactScreen
    GoRoute(
      path: '/contact',
      builder: (context, state) => const ContactScreen(),
    ),

    // ========================================================
    // EXERCISE 3 — Auth screens (login + dashboard)
    // ========================================================
    // /login is intentionally kept OUTSIDE the shell so the
    // bottom nav bar does NOT appear on the login screen.
    GoRoute(
      path: '/login',
      builder: (context, state) => LoginScreen(authService: _authService),
    ),

    GoRoute(
      path: '/dashboard',
      builder: (context, state) => DashboardScreen(authService: _authService),
    ),

    // ========================================================
    // EXERCISE 2 — Path parameters & query strings
    // ========================================================

    // /products — shows a list of clickable product buttons
    GoRoute(
      path: '/products',
      builder: (context, state) => const ProductListScreen(),
    ),

    // /product/:id — the ':id' is a path parameter.
    // When the user visits /product/3, state.pathParameters['id']
    // will equal the string '3'. We pass it to the screen.
    GoRoute(
      path: '/product/:id',
      builder: (context, state) {
        // Read the :id segment from the URL
        final String id = state.pathParameters['id']!;
        return ProductDetailScreen(productId: id);
      },
    ),

    // /search — reads a query string parameter  ?q=flutter
    // context.go('/search?q=flutter') sets uri.queryParameters['q']
    GoRoute(
      path: '/search',
      builder: (context, state) {
        // queryParameters returns null if the param is missing,
        // so we use ?? '' as a safe default.
        final String? query = state.uri.queryParameters['q'];
        return SearchScreen(query: query ?? '');
      },
    ),

    // ========================================================
    // CHALLENGE 1 — ShellRoute with persistent bottom nav
    // ========================================================
    // ShellRoute wraps a GROUP of child routes inside a single
    // persistent shell widget (ShellScaffold).
    //
    // How it works:
    //   • The shell's builder receives `child` — the widget
    //     that corresponds to the currently matched sub-route.
    //   • When the user switches tabs, only `child` changes;
    //     the bottom nav bar (in ShellScaffold) stays alive.
    ShellRoute(
      builder: (context, state, child) {
        // `child` is the currently active tab screen.
        // We hand it to ShellScaffold which places it in the
        // Scaffold body and renders the persistent bottom nav.
        return ShellScaffold(child: child);
      },
      routes: [
        // Tab 0 — Home tab (/shell-home)
        // We use a separate path so it doesn't clash with the
        // Exercise-1 '/' route.
        GoRoute(
          path: '/shell-home',
          builder: (context, state) => const ShellHomeScreen(),
          routes: [
            // /shell-home/article/:id — detail screen pushed
            // ON TOP of the Home tab. The bottom nav remains
            // visible because this route is nested inside the
            // ShellRoute.
            GoRoute(
              path: 'article/:id',
              builder: (context, state) {
                final String id = state.pathParameters['id']!;
                return ArticleDetailScreen(articleId: id);
              },
            ),
          ],
        ),

        // Tab 1 — Explore tab
        GoRoute(
          path: '/explore',
          builder: (context, state) => const ExploreScreen(),
        ),

        // Tab 2 — Profile tab
        GoRoute(
          path: '/profile',
          builder: (context, state) => const ProfileScreen(),
        ),
      ],
    ),
  ],
);

// ────────────────────────────────────────────────────────────
// ROOT WIDGET
// ────────────────────────────────────────────────────────────
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // EXERCISE 1 NOTE:
    // We use MaterialApp.router() instead of MaterialApp().
    // MaterialApp.router() accepts a routerConfig which takes
    // our GoRouter instance. This is the ONLY change needed
    // from the old MaterialApp() setup.
    return MaterialApp.router(
      title: 'go_router Assignment',
      debugShowCheckedModeBanner: false,

      // routerConfig wires go_router into Flutter's navigation
      // system. From this point on, context.go() / context.push()
      // will use the routes we defined in _router above.
      routerConfig: _router,
    );
  }
}
