import 'package:flutter/material.dart';

class Negocio {
  final String nome;
  final String descricao;
  final double lat;
  final double lng;
  final Color cor;

  Negocio({
    required this.nome,
    required this.descricao,
    required this.lat,
    required this.lng,
    required this.cor,
  });
}