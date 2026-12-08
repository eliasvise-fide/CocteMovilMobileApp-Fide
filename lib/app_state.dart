import 'package:flutter/material.dart'
    show ChangeNotifier, Color, Colors, VoidCallback;

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  String _tipoEvento = '';
  String get tipoEvento => _tipoEvento;
  set tipoEvento(String value) {
    _tipoEvento = value;
  }

  DateTime? _fechaEvento;
  DateTime? get fechaEvento => _fechaEvento;
  set fechaEvento(DateTime? value) {
    _fechaEvento = value;
  }

  String _nombrecompleto = '';
  String get nombrecompleto => _nombrecompleto;
  set nombrecompleto(String value) {
    _nombrecompleto = value;
  }

  int _cantidadpersonas = 0;
  int get cantidadpersonas => _cantidadpersonas;
  set cantidadpersonas(int value) {
    _cantidadpersonas = value;
  }

  int _numerotelefono = 0;
  int get numerotelefono => _numerotelefono;
  set numerotelefono(int value) {
    _numerotelefono = value;
  }

  String _correo = '';
  String get correo => _correo;
  set correo(String value) {
    _correo = value;
  }

  String _descripcion = '';
  String get descripcion => _descripcion;
  set descripcion(String value) {
    _descripcion = value;
  }

  String _tipoPago = '';
  String get tipoPago => _tipoPago;
  set tipoPago(String value) {
    _tipoPago = value;
  }
}
