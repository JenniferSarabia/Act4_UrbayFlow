import 'package:flutter/material.dart';
import 'pagina_base.dart';

class PaginaNovedades extends StatelessWidget {
  const PaginaNovedades({super.key});
  @override
  Widget build(BuildContext context) {
    return const PaginaBase(
      titulo: "NOVEDADES",
      subtitulo: "Recién Llegado al Almacén",
      imageUrl: 'https://raw.githubusercontent.com/JenniferSarabia/Imagenes-para-Flutter-6J-11-Febrero/refs/heads/main/11.jfif', // Zapatillas Nuevas
    );
  }
}
