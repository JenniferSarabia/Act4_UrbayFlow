import 'package:flutter/material.dart';

class PaginaBase extends StatelessWidget {
  final String titulo;
  final String subtitulo;
  final String imageUrl;

  const PaginaBase({
    super.key,
    required this.titulo,
    required this.subtitulo,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(titulo)),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE1E9F8), Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 250,
                height: 250,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: const [
                    BoxShadow(color: Colors.black12, blurRadius: 20, offset: Offset(0, 10)),
                  ],
                  border: Border.all(color: const Color(0xFF004691), width: 3),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(125),
                  child: Image.network(
                    imageUrl,
                    width: 230,
                    height: 230,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.error, size: 100, color: Colors.redAccent),
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Center(
                          child: CircularProgressIndicator(
                              value: loadingProgress.expectedTotalBytes != null
                                  ? loadingProgress.cumulativeBytesLoaded /
                                      loadingProgress.expectedTotalBytes!
                                  : null));
                    },
                  ),
                ),
              ),
              const SizedBox(height: 40),
              Text(
                titulo,
                style: const TextStyle(
                    fontSize: 32, fontWeight: FontWeight.w900, color: Color(0xFF004691), letterSpacing: 2),
              ),
              const SizedBox(height: 10),
              Text(
                subtitulo,
                style: const TextStyle(fontStyle: FontStyle.italic, fontSize: 18, color: Colors.black54),
              ),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}
