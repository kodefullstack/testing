import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/features/global/presentation/blocs/appstatus/appstatus_bloc.dart';
import 'package:flutter_clean_architecture/features/theme/presentation/blocs/theme/theme_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:flutter/material.dart';

class AppProviders extends StatelessWidget {
  final GetIt getIt;
  final Widget child;
  const AppProviders({super.key, required this.getIt, required this.child});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => getIt<AppStatusBloc>()),
        BlocProvider(create: (context) => getIt<ThemeBloc>()),
      ],
      child: child,
    );
  }
}
