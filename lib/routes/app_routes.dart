import 'package:flutter/material.dart';
import '../screens/screens.dart';

class AppRoutes {
  static const initialRoute = 'login';
  static Map<String, Widget Function(BuildContext)> routes = {
    'login': (BuildContext context) => const LoginScreen(),
    'register': (BuildContext context) => const RegisterScreen(),
    'home': (BuildContext context) => const HomeScreen(),
    'list_product': (BuildContext context) => const ListProductScreen(),
    'add_product': (BuildContext context) => const AddProductScreen(),
    'edit_product': (BuildContext context) => const EditProductScreen(),
    'list_category': (BuildContext context) => const ListCategoryScreen(),
    'add_category': (BuildContext context) => const AddCategoryScreen(),
    'edit_category': (BuildContext context) => const EditCategoryScreen(),
    'list_prov': (BuildContext context) => const ListProvScreen(),
    'add_prov': (BuildContext context) => const AddProvScreen(),
    'edit_prov': (BuildContext context) => const EditProvScreen(),
    'error': (BuildContext context) => const ErrorScreen(),
  };

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    return MaterialPageRoute(builder: (context) => const ErrorScreen());
  }
}
