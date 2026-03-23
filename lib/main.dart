import 'package:flutter/material.dart';
import 'package:myapp/LasPaginas/pagina_base.dart';
import 'LasPaginas/pantalla_inicio.dart';
import 'LasPaginas/pagina_colecciones.dart';
import 'LasPaginas/pagina_novedades.dart';
import 'LasPaginas/pagina_ofertas.dart';
import 'LasPaginas/pagina_productos.dart';

void main() {
  runApp(const UrbaAndFlowApp());
}

class UrbaAndFlowApp extends StatelessWidget {
  const UrbaAndFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Urba y Flow',
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: const Color(0xFF004691), // Azul Urba y Flow
        scaffoldBackgroundColor:
            const Color(0xFFE1E9F8), // Fondo azul claro bonito
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF004691),
          foregroundColor: Colors.white,
          elevation: 10,
          shadowColor: Colors.black45,
          centerTitle: true,
          titleTextStyle: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
              color: Colors.white),
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Color(0xFF004691),
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white70,
          selectedIconTheme: IconThemeData(size: 30),
          unselectedIconTheme: IconThemeData(size: 24),
        ),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _widgetOptions = <Widget>[
    PantallaInicio(),
    PaginaColecciones(),
    PaginaNovedades(),
    PaginaOfertas(),
    PaginaProductos(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.collections_bookmark),
            label: 'Colecciones',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.new_releases),
            label: 'Novedades',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_offer),
            label: 'Ofertas',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag),
            label: 'Productos',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}
