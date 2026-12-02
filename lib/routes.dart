import 'package:get/get.dart';
import 'package:flutter_application_pas/pages/main_menu_page.dart';
import 'package:flutter_application_pas/pages/login_page.dart';

class Routes {
  static const login = '/login';
  static const mainMenu = '/main-menu';

  static final pages = [
    GetPage(name: login, page: () => const LoginPage()),
    GetPage(name: mainMenu, page: () => const MainMenuPage()),
  ];
}
