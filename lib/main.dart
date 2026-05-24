import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

void main() {
  runApp(const AquiTemApp());
}

class AquiTemApp extends StatelessWidget {
  const AquiTemApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AquiTem',
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AquiTem'),
        centerTitle: true,
      ),
      body: FlutterMap(
        options: const MapOptions(
          initialCenter: LatLng(-18.8514, -41.9498),
          initialZoom: 13,
        ),
       children: [
  TileLayer(
    urlTemplate:
        'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
    userAgentPackageName: 'com.example.aquitem',
  ),

  MarkerLayer(
    markers: [
      Marker(
        point: LatLng(-18.8514, -41.9498),
        width: 80,
        height: 80,
        child: GestureDetector(
  onTap: () {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Papelaria Central'),
        content: const Text(
          'Impressões, papelaria e acessórios.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('Fechar'),
          ),
        ],
      ),
    );
  },
  child: const Icon(
    Icons.location_on,
    size: 40,
    color: Colors.red,
  ),
),
      ),
       Marker(
      point: LatLng(-18.8600, -41.9400),
      width: 80,
      height: 80,
      child: GestureDetector(
        onTap: () {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Restaurante Sabor Mineiro'),
              content: const Text(
                'Almoço, marmitas e comida mineira.',
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text('Fechar'),
                ),
              ],
            ),
          );
        },
        child: const Icon(
          Icons.location_on,
          size: 40,
          color: Colors.blue,
        ),
      ),
    ),
       Marker(
      point: LatLng(-18.8700, -41.9600),
      width: 80,
      height: 80,
      child: GestureDetector(
        onTap: () {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Bar do Ronaldo'),
              content: const Text(
                'O melhor da comida de buteco',
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text('Fechar'),
                ),
              ],
            ),
          );
        },
        child: const Icon(
          Icons.location_on,
          size: 40,
          color: Colors.pink,
        ),
      ),
    
       ),
    ],
  ),
],
      ),
    );
  }
}