import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';

class TimerProvider with ChangeNotifier {
  late Timer _timer;

  String _hora = "";
  String _minuto = "";
  String _segundo = "";
  String _nombreDia = "";
  String _fechaCompleta = "";

  String get hora => _hora;
  String get minuto => _minuto;
  String get segundo => _segundo;
  String get nombreDia => _nombreDia;
  String get fechaCompleta => _fechaCompleta;

  TimerProvider() {
    initializeDateFormatting('es_ES', null).then((_) {
      _actualizarTiempo();
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        _actualizarTiempo();
      });
    });
  }

  void _actualizarTiempo() {
    final ahora = DateTime.now();

    _hora = DateFormat('HH').format(ahora);
    _minuto = DateFormat('mm').format(ahora);
    _segundo = DateFormat('ss').format(ahora);
    _nombreDia = DateFormat('EEEE', 'es_ES').format(ahora);
    _fechaCompleta = DateFormat('dd/MM/yy').format(ahora);

    notifyListeners();
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }
}
