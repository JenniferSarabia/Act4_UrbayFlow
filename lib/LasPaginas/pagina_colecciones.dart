import 'package:flutter/material.dart';
import 'pagina_base.dart';

class PaginaColecciones extends StatelessWidget {
  const PaginaColecciones({super.key});
  @override
  Widget build(BuildContext context) {
    return const PaginaBase(
      titulo: "COLECCIONES",
      subtitulo: "Tendencias de Temporada",
      imageUrl: 'https://raw.githubusercontent.com/JenniferSarabia/Imagenes-para-Flutter-6J-11-Febrero/refs/heads/main/photo-1445205170230-053b83016050.jfif', // Colección de Ropa
    );
  }
}