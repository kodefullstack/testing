import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/core/app_injections.dart';
import 'package:flutter_clean_architecture/core/app_providers.dart';
import 'package:flutter_clean_architecture/core/app_routes.dart';
import 'package:flutter_clean_architecture/core/config/env.dart';
import 'package:flutter_clean_architecture/core/constants/route_constants.dart';
import 'package:flutter_clean_architecture/core/utils/environment.dart';
import 'package:flutter_clean_architecture/features/global/presentation/blocs/appstatus/appstatus_bloc.dart';
import 'package:flutter_clean_architecture/features/global/presentation/blocs/appstatus/appstatus_state.dart';
import 'package:flutter_clean_architecture/features/theme/presentation/blocs/theme/theme_bloc.dart';
import 'package:flutter_clean_architecture/features/theme/presentation/blocs/theme/theme_state.dart';
import 'package:flutter_clean_architecture/l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get_it/get_it.dart';

// Global key untuk akses Navigator & ScaffoldMessenger
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final config = ConfigEnv(Environment.dev);
  final getIt = await getDependencies(config);
  runApp(
    AppProviders(
      getIt: getIt,
      child: MyApp(getIt: getIt),
    ),
  );
}

class MyApp extends StatelessWidget {
  final GetIt getIt;
  const MyApp({super.key, required this.getIt});

  @override
  Widget build(BuildContext context) {
    AppRoutes appRoutes = AppRoutes(getIt: getIt);

    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, state) {
        var theme = ThemeData(
          primaryColor: Colors.blue,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        );

        state.whenOrNull(
          configured: (config, themeData, harmonyColors, subState) {
            theme = themeData;
          },
        );

        return MaterialApp(
          title: 'Some App Name',
          debugShowCheckedModeBanner: false,
          theme: theme,
          navigatorKey: navigatorKey,
          initialRoute: RouteConstants.theme,
          onGenerateRoute: appRoutes.onGenerateRoute,
          supportedLocales: const [
            Locale('en'),
            Locale('id'), // Indonesia
          ],
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          builder: (context, child) {
            // Wrapper untuk handle loading & message
            return _AppStatusWrapper(child: child!);
          },
        );
      },
    );
  }
}

/// Widget wrapper untuk handle loading overlay dan snackbar message
class _AppStatusWrapper extends StatefulWidget {
  final Widget child;
  const _AppStatusWrapper({required this.child});

  @override
  State<_AppStatusWrapper> createState() => _AppStatusWrapperState();
}

class _AppStatusWrapperState extends State<_AppStatusWrapper> {
  bool _showLoading = false;
  String _loadingMessage = '';

  @override
  Widget build(BuildContext context) {
    return BlocListener<AppStatusBloc, AppStatusState>(
      listener: (context, state) {
        state.mapOrNull(
          loading: (value) {
            setState(() {
              _showLoading = true;
              _loadingMessage = value.message;
            });
          },
          message: (value) {
            setState(() {
              _showLoading = false;
            });

            // Show snackbar
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Row(
                  children: [
                    Icon(Icons.info_outline, color: Theme.of(context).primaryColor),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        value.message,
                        style: const TextStyle(color: Colors.black87),
                        textAlign: TextAlign.start,
                      ),
                    ),
                  ],
                ),
                behavior: SnackBarBehavior.floating,
                margin: EdgeInsets.only(bottom: MediaQuery.of(context).size.height - 150, left: 16, right: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: Theme.of(context).primaryColor, width: 1),
                ),
                padding: const EdgeInsets.all(16),
                backgroundColor: Colors.white,
              ),
            );
          },
          initial: (value) {
            setState(() {
              _showLoading = false;
            });
          },
        );
      },
      child: Stack(
        children: [
          widget.child,
          if (_showLoading)
            Container(
              color: Colors.black.withValues(alpha: 0.5),
              child: Center(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircularProgressIndicator(color: Theme.of(context).primaryColor),
                        const SizedBox(height: 16),
                        Text(_loadingMessage),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
