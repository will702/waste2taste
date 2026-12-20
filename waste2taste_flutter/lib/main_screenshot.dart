import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'main.dart';
import 'router.dart';
import 'theme.dart';
import 'providers/auth_provider.dart';
import 'providers/pantry_provider.dart';
import 'providers/recipes_provider.dart';
import 'providers/history_provider.dart';
import 'models/user.dart';
import 'models/pantry_item.dart';
import 'models/recipe.dart';
import 'models/cooked_meal.dart';
import 'data/catalog.dart';

class MockAuthNotifier extends AuthNotifier {
  static MockAuthNotifier? instance;

  MockAuthNotifier() {
    instance = this;
  }

  AppUser? _user;

  @override
  Future<AppUser?> build() async {
    return _user;
  }

  void setUser(AppUser? user) {
    _user = user;
    state = AsyncData(user);
  }
}

class MockPantryNotifier extends PantryNotifier {
  @override
  Future<List<PantryItem>> build() async {
    return [
      const PantryItem(id: '1', ingredientId: 'egg', quantity: 6),
      const PantryItem(id: '2', ingredientId: 'bread', quantity: 2),
      const PantryItem(id: '3', ingredientId: 'tomato', quantity: 3),
      const PantryItem(id: '4', ingredientId: 'rice', quantity: 1),
    ];
  }
}

class MockRecipesNotifier extends RecipesNotifier {
  @override
  Future<List<Recipe>> build() async {
    return catalogRecipes;
  }
}

class MockRecommendationsNotifier extends RecommendationsNotifier {
  @override
  Future<List<Recipe>> build() async {
    return catalogRecipes;
  }
}

class MockHistoryNotifier extends HistoryNotifier {
  @override
  Future<List<CookedMeal>> build() async {
    return [];
  }
}

void main() {
  runApp(
    ProviderScope(
      overrides: [
        authProvider.overrideWith(() => MockAuthNotifier()),
        pantryProvider.overrideWith(() => MockPantryNotifier()),
        recipesProvider.overrideWith(() => MockRecipesNotifier()),
        recommendationsProvider.overrideWith(() => MockRecommendationsNotifier()),
        historyProvider.overrideWith(() => MockHistoryNotifier()),
      ],
      child: const Waste2TasteScreenshotApp(),
    ),
  );
}

class Waste2TasteScreenshotApp extends ConsumerWidget {
  const Waste2TasteScreenshotApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    return MaterialApp.router(
      title: 'Waste2Taste Screenshots',
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      routerConfig: router,
      builder: (context, child) => ScreenshotCycleWrapper(child: child!),
    );
  }
}

class ScreenshotCycleWrapper extends ConsumerStatefulWidget {
  final Widget child;
  const ScreenshotCycleWrapper({super.key, required this.child});

  @override
  ConsumerState<ScreenshotCycleWrapper> createState() => _ScreenshotCycleWrapperState();
}

class _ScreenshotCycleWrapperState extends ConsumerState<ScreenshotCycleWrapper> {
  @override
  void initState() {
    super.initState();
    _startCycle();
  }

  void _startCycle() async {
    // Wait for app to boot (Landing Screen)
    print("--- [SCREENSHOT_CYCLE] Landing Screen (Step 0) ---");
    await Future.delayed(const Duration(seconds: 4));

    final router = ref.read(routerProvider);

    // Navigate to Login
    if (mounted) {
      print("--- [SCREENSHOT_CYCLE] Login Screen (Step 1) ---");
      router.go('/login');
    }
    await Future.delayed(const Duration(seconds: 4));

    // Log in
    if (mounted) {
      print("--- [SCREENSHOT_CYCLE] Logging in ---");
      MockAuthNotifier.instance?.setUser(
        AppUser(
          id: '00000000-0000-0000-0000-000000000000',
          email: 'test@example.com',
          accessToken: 'dummy-token',
        ),
      );
    }
    // Auth provider notifies listener, which redirects to /app/home
    await Future.delayed(const Duration(seconds: 4));
    
    // Navigate to Scan Screen
    if (mounted) {
      print("--- [SCREENSHOT_CYCLE] Scan Screen (Step 2) ---");
      router.go('/app/scan');
    }
    await Future.delayed(const Duration(seconds: 4));

    // Navigate to Recommendations / Recipes List Screen
    if (mounted) {
      print("--- [SCREENSHOT_CYCLE] Recipes Screen (Step 3) ---");
      router.go('/app/recipes');
    }
    await Future.delayed(const Duration(seconds: 4));

    // Navigate to Recipe Detail Screen
    if (mounted) {
      print("--- [SCREENSHOT_CYCLE] Recipe Detail Screen (Step 4) ---");
      router.go('/app/recipe/nasi-goreng');
    }
    await Future.delayed(const Duration(seconds: 4));

    print("--- [SCREENSHOT_CYCLE] Cycle Completed! ---");
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
