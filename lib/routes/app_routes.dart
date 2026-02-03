/// File Responsibility: Centralized named route constants used across the app.
///
/// Keep route names consistent and import them where navigation is required.
/// Avoid importing screen widgets or creating navigation logic here; this
/// file is only for route name definitions.
///
/// TODO: Consider adding strongly-typed route argument keys or an
/// `onGenerateRoute` helper when routes require typed parameters.
class AppRoutes {
  AppRoutes._();

  /// Home route for the main product list screen.
  static const String home = '/home';

  /// Login route for authentication flow.
  static const String login = '/login';

  /// Product detail route. Note: Add argument handling (e.g., product id)
  /// in the router or when implementing `onGenerateRoute`.
  static const String productDetail = '/product_detail';

  /// Shopping cart route.
  static const String cart = '/cart';
}
