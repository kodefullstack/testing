import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/core/constants/route_constants.dart';
import 'package:flutter_clean_architecture/features/test/presentation/blocs/page_with_parameters/page_with_parameters_bloc.dart';
import 'package:flutter_clean_architecture/features/test/presentation/pages/page_with_parameters/page_with_parameters_page.dart';
import 'package:flutter_clean_architecture/features/theme/presentation/blocs/theme/theme_bloc.dart';
import 'package:flutter_clean_architecture/features/theme/presentation/pages/theme/theme_page.dart';
import 'package:get_it/get_it.dart';

class AppRoutes {
  final GetIt getIt;
  AppRoutes({required this.getIt});

  Route? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteConstants.theme:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(create: (context) => getIt<ThemeBloc>(), child: const ThemePage()),
        );
      case RouteConstants.pageWithParameters:
        final parameter = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => getIt<PageWithParametersBloc>(),
            child: PageWithParametersPage(parameter: parameter),
          ),
        );
      default:
        return null;
    }
  }
}
