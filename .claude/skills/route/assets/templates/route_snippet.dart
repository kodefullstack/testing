// Template: Route Snippet
// Tambahkan di lib/core/constants/route_constants.dart:
//   static const String {subfeature} = '/{subfeature}';

// Tambahkan di lib/core/app_routes.dart (sebelum default):
//
// Tanpa parameter:
// case RouteConstants.{subfeature}:
//   return MaterialPageRoute(
//     builder: (context) => BlocProvider(
//       create: (context) => getIt<{Subfeature}Bloc>(),
//       child: const {Subfeature}Page(),
//     ),
//   );
//
// Dengan parameter:
// case RouteConstants.{subfeature}:
//   final args = settings.arguments as Map<String, dynamic>;
//   return MaterialPageRoute(
//     builder: (context) => BlocProvider(
//       create: (context) => getIt<{Subfeature}Bloc>(),
//       child: {Subfeature}Page(parameter: args),
//     ),
//   );
