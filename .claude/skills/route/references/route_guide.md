# Route Guide

Panduan mendaftarkan route baru di `route_constants.dart` dan `app_routes.dart`.

## route_constants.dart

```dart
class RouteConstants {
  RouteConstants._();

  static const String initial = '/theme';
  static const String theme = '/theme';
  
  // Tambahkan di sini
  static const String login = '/login';
  static const String register = '/register';
}
```

## app_routes.dart — Pattern Dasar

```dart
case RouteConstants.login:
  return MaterialPageRoute(
    builder: (context) => BlocProvider(
      create: (context) => getIt<LoginBloc>(),
      child: const LoginPage(),
    ),
  );
```

## app_routes.dart — Dengan Parameter

```dart
case RouteConstants.productDetail:
  final args = settings.arguments as Map<String, dynamic>;
  return MaterialPageRoute(
    builder: (context) => BlocProvider(
      create: (context) => getIt<ProductDetailBloc>(),
      child: ProductDetailPage(productId: args['id'] as String),
    ),
  );
```

## Navigasi ke Route

```dart
// Tanpa parameter
Navigator.pushNamed(context, RouteConstants.login);

// Dengan parameter
Navigator.pushNamed(
  context,
  RouteConstants.productDetail,
  arguments: {'id': productId},
);
```

## Aturan

- `default: return null` tetap di akhir switch
- Tambahkan case sebelum `default:`
