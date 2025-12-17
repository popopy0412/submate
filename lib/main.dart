import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app_initializer.dart';
import 'ui/screen/detail/subscription_detail_screen.dart';
import 'ui/screen/splash_screen.dart';

void main() async {
  await AppInitializer.initialize();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: AppInitializer.providers,
      child: MaterialApp(
        title: 'Submate',
        navigatorKey: AppInitializer.navigatorKey,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
          useMaterial3: true,
          fontFamily: 'Pretendard',
        ),
        home: const SplashScreen(),
        onGenerateRoute: _onGenerateRoute,
      ),
    );
  }

  Route<dynamic>? _onGenerateRoute(RouteSettings settings) {
    final uri = Uri.parse(settings.name ?? '');

    // /subscription/:id 패턴 처리
    if (uri.pathSegments.length == 2 && uri.pathSegments[0] == 'subscription') {
      final subscriptionId = uri.pathSegments[1];
      return MaterialPageRoute(
        builder: (_) => SubscriptionDetailScreen(subscriptionId: subscriptionId),
        settings: settings,
      );
    }

    return null;
  }
}
