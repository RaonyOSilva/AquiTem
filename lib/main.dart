import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'models/negocio.dart';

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

final negocios = [
  Negocio(
    nome: "Papelaria Central",
    descricao: "Impressões e papelaria.",
    lat: -18.8514,
    lng: -41.9498,
    cor: Colors.red,
  ),

  Negocio(
    nome: "Restaurante Sabor Mineiro",
    descricao: "Comida mineira e marmitas.",
    lat: -18.8600,
    lng: -41.9400,
    cor: Colors.blue,
  ),

  Negocio(
    nome: "Tech Cell",
    descricao: "Capinhas e acessórios.",
    lat: -18.8700,
    lng: -41.9450,
    cor: Colors.orange,
  ),
];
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
    markers: negocios.map((negocio) {
  return Marker(
    point: LatLng(
      negocio.lat,
      negocio.lng,
    ),
    width: 80,
    height: 80,
    child: GestureDetector(
      onTap: () {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(negocio.nome),
            content: Text(
              negocio.descricao,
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
      child: Icon(
        Icons.location_on,
        size: 40,
        color: negocio.cor,
      ),
    ),
  );
}).toList(),
  ),
],
      ),
    );
  }
}