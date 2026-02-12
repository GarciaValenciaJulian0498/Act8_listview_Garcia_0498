import 'package:flutter/material.dart';

void main() => runApp(AppCarro());

class AppCarro extends StatelessWidget {
  const AppCarro({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Agencia de Carros",
      home: Carros()
    );
  }
}

class Carros extends StatelessWidget {
  const Carros({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Agencia de Carros el Garcia",
          style: TextStyle(color: Colors.black), // Texto en blanco como pediste
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
        leading: const Icon(Icons.camera_alt, color: Colors.black),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite, color: Colors.red),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.edit, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.separated(
  padding: const EdgeInsets.all(20),
  itemCount: 4,
  // Separador transparente para dar espacio entre tarjetas
  separatorBuilder: (context, index) => const SizedBox(height: 15),
  itemBuilder: (context, index) {
    // Definimos estilos por índice para que cada uno sea único
    List<Color> backgrounds = [
      const Color(0xFFE8EAF6), // Azul indigo suave
      const Color(0xFFF1F8E9), // Verde lima suave
      const Color(0xFFFFFDE7), // Amarillo pastel
      const Color(0xFFFFEBEE), // Rosa suave
    ];
    
    List<Color> accentColors = [
      Colors.indigo,
      Colors.lightGreen[800]!,
      Colors.orange[800]!,
      Colors.red[800]!,
    ];

    List<IconData> icons = [
      Icons.rocket_launch_rounded,
      Icons.energy_savings_leaf_rounded,
      Icons.star_rounded,
      Icons.favorite_rounded,
    ];

    List<String> titles = ['Nissan Versa', 'Toyota Yaris', 'Kia Rio', 'Carro del Bienestar'];

    return Container(
      decoration: BoxDecoration(
        color: backgrounds[index],
        borderRadius: BorderRadius.circular(20),
        // Sutil sombra para dar profundidad moderna
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        leading: CircleAvatar(
          backgroundColor: accentColors[index].withOpacity(0.2),
          child: Icon(icons[index], color: accentColors[index]),
        ),
        title: Text(
          titles[index],
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF2C3E50),
          ),
        ),
        subtitle: const Text('Toca para ver más detalles'),
        trailing: Icon(Icons.chevron_right, color: accentColors[index]),
        // Parte funcional: Acción al presionar
        //onTap: () {
          //print('Seleccionaste: ${titles[index]}');
          //ScaffoldMessenger.of(context).showSnackBar(
            //SnackBar(
              //content: Text('Accediendo a ${titles[index]}...'),
              //backgroundColor: accentColors[index],
              //behavior: SnackBarBehavior.floating,
              //shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            //),
          //);
        //},
      ),
    );
  },
),
    );
  }
}//Fin clase carros