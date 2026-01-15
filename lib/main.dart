import 'package:car_house/views/auth/ui/onboarding_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'constants/supabase_constants.dart';
import 'providers/favorite_provider.dart';
import 'providers/cart_provider.dart';
import 'providers/supabase_auth_provider.dart';
import 'providers/app_data_provider.dart';
import 'views/navBar/ui/nav_bar.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Supabase
  await Supabase.initialize(
    url: SupabaseConstants.supabaseUrl,
    anonKey: SupabaseConstants.supabaseAnonKey,
  );

  // Validate session - try to refresh if exists
  bool isLoggedIn = false;
  final session = Supabase.instance.client.auth.currentSession;

  if (session != null) {
    try {
      // Try to refresh the session to validate it
      await Supabase.instance.client.auth.refreshSession();
      isLoggedIn = true;
    } catch (e) {
      // Session is invalid, sign out to clear stale tokens
      debugPrint('Session invalid, signing out: $e');
      try {
        await Supabase.instance.client.auth.signOut();
      } catch (_) {}
      isLoggedIn = false;
    }
  }

  // Create providers
  final favoriteProvider = FavoriteProvider();
  final cartProvider = CartProvider();

  // Only load user-specific data if logged in
  if (isLoggedIn) {
    await favoriteProvider.loadFavorites();
    await cartProvider.loadCart();
  }

  runApp(
    MyApp(
      favoriteProvider: favoriteProvider,
      cartProvider: cartProvider,
      isLoggedIn: isLoggedIn,
    ),
  );
}

class MyApp extends StatelessWidget {
  final FavoriteProvider favoriteProvider;
  final CartProvider cartProvider;
  final bool isLoggedIn;

  const MyApp({
    super.key,
    required this.favoriteProvider,
    required this.cartProvider,
    required this.isLoggedIn,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: favoriteProvider),
        ChangeNotifierProvider.value(value: cartProvider),
        ChangeNotifierProvider(create: (_) => SupabaseAuthProvider()),
        ChangeNotifierProvider(create: (_) => AppDataProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Car House',
        theme: ThemeData(
          useMaterial3: true,
          fontFamily: 'Poppins',
          scaffoldBackgroundColor: Colors.white,
        ),
        // Listen to Auth State logic is better inside a wrapper, but for now:
        home: isLoggedIn ? const NavBar() : const OnBoardingView(),
      ),
    );
  }
}
