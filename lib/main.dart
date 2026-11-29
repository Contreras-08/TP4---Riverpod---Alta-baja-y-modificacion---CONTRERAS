import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'theme/app_theme.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/home_screen.dart';
import 'screens/detalle_screen.dart';
import 'screens/form_destino_screen.dart';

void main() {
  runApp(const ProviderScope(child: DestinosApp()));
}

class DestinosApp extends StatelessWidget {
  const DestinosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Destinos del Mundo',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      initialRoute: '/login',
      routes: {
        '/login': (_) => const LoginScreen(),
        '/register': (_) => const RegisterScreen(),
        '/home': (_) => const HomeScreen(),
        '/detalle': (_) => const DetalleScreen(),
        '/form': (_) => const FormDestinoScreen(),
      },
    );
  }
}
