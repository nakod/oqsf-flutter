import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:oqsf_flutter_app/app/core/providers/auth_provider.dart';
import 'package:oqsf_flutter_app/app/core/providers/claim_provider.dart';
import 'package:oqsf_flutter_app/l10n/app_localizations.dart';
import 'package:oqsf_flutter_app/app/utils/utils.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:oqsf_flutter_app/app/core/routes/router.dart';
import 'package:oqsf_flutter_app/app/core/get_it.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeApp();
  await setupDependencies();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ClaimProvider()),
        Provider<AppRouter>(create: (_) => AppRouter()),
      ],
      builder: (context, child) {
        final GoRouter goRouter = Provider.of<AppRouter>(
          context,
          listen: false,
        ).router;
        return MaterialApp.router(
          supportedLocales: AppLocal.locales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          scaffoldMessengerKey: scaffoldKey,
          debugShowCheckedModeBanner: false,
          theme: appDefaultTheme,
          routerConfig: goRouter,
        );
      },
    );
  }
}

class AppLocal {
  static final locales = [const Locale('fr'), const Locale('en')];
}
