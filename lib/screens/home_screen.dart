import 'package:desktop_clock/providers/theme_provider.dart';
import 'package:desktop_clock/providers/timer_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:flip_panel_plus/flip_panel_plus.dart';

double _txtSize = 180;
double _txtSizeAdd = 20;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context);
    var _bgColor = theme.bgColor;

    void _abrirMenu(BuildContext context) {
      showModalBottomSheet(
        context: context,
        backgroundColor: Colors.transparent,
        builder: (context) {
          return _MenuTemas();
        },
      );
    }

    return GestureDetector(
      onTap: () {
        print('Tocando pantalla');
        _abrirMenu(context);
      },
      child: Scaffold(
        backgroundColor: _bgColor,
        body: Container(
          height: double.infinity,
          width: double.infinity,

          // color: Colors.red,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [BoxContainer(), SizedBox(height: 20), BoxContainerAdd()],
          ),
        ),
      ),
    );
  }
}

class BoxContainer extends StatelessWidget {
  const BoxContainer({super.key});

  @override
  Widget build(BuildContext context) {
    double viewH = MediaQuery.of(context).size.height;
    double viewW = MediaQuery.of(context).size.width;

    final reloj = context.watch<TimerProvider>();

    final theme = Provider.of<ThemeProvider>(context);
    var _bgBoxColor = theme.bgBoxColor;
    var _txtColor = theme.txtColor;

    return Container(
      height: viewH * 0.3,
      width: viewH * 0.3,
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: _bgBoxColor,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 400),

            transitionBuilder: (child, animation) {
              return AnimatedBuilder(
                animation: animation,
                child: child,
                builder: (context, child) {
                  return Opacity(
                    opacity: animation.value,
                    child: Transform.scale(
                      scale: 0.95 + (0.05 * animation.value),
                      child: child,
                    ),
                  );
                },
              );
            },

            child: Text(
              reloj.fechaCompleta,
              key: ValueKey(reloj.fechaCompleta),
              style: TextStyle(
                color: _txtColor,
                fontSize: _txtSizeAdd,
                height: 1.0,
                fontFamily: 'Sniglet',
              ),
            ),
          ),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 400),

            transitionBuilder: (child, animation) {
              return AnimatedBuilder(
                animation: animation,
                child: child,
                builder: (context, child) {
                  return Opacity(
                    opacity: animation.value,
                    child: Transform.scale(
                      scale: 0.95 + (0.05 * animation.value),
                      child: child,
                    ),
                  );
                },
              );
            },

            child: Text(
              reloj.hora,
              key: ValueKey(reloj.hora),
              style: TextStyle(
                color: _txtColor,
                fontSize: _txtSize,
                height: 1.0,
                fontFamily: 'Sniglet',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class BoxContainerAdd extends StatelessWidget {
  const BoxContainerAdd({super.key});

  @override
  Widget build(BuildContext context) {
    double viewH = MediaQuery.of(context).size.height;
    // double viewW = MediaQuery.of(context).size.width;

    final reloj = context.watch<TimerProvider>();

    final theme = Provider.of<ThemeProvider>(context);
    var _bgBoxColor = theme.bgBoxColor;
    var _txtColor = theme.txtColor;

    return Stack(
      children: [
        Container(
          height: viewH * 0.3,
          width: viewH * 0.3,
          padding: EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: _bgBoxColor,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),

                transitionBuilder: (child, animation) {
                  return AnimatedBuilder(
                    animation: animation,
                    child: child,
                    builder: (context, child) {
                      return Opacity(
                        opacity: animation.value,
                        child: Transform.scale(
                          scale: 0.95 + (0.05 * animation.value),
                          child: child,
                        ),
                      );
                    },
                  );
                },

                child: Text(
                  reloj.nombreDia,
                  key: ValueKey(reloj.nombreDia),
                  style: TextStyle(
                    color: _txtColor,
                    fontSize: _txtSizeAdd,
                    height: 1.0,
                    fontFamily: 'Sniglet',
                  ),
                ),
              ),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),

                transitionBuilder: (child, animation) {
                  return AnimatedBuilder(
                    animation: animation,
                    child: child,
                    builder: (context, child) {
                      return Opacity(
                        opacity: animation.value,
                        child: Transform.scale(
                          scale: 0.95 + (0.05 * animation.value),
                          child: child,
                        ),
                      );
                    },
                  );
                },

                child: Text(
                  key: ValueKey(reloj.minuto),
                  reloj.minuto,
                  style: TextStyle(
                    color: _txtColor,
                    fontSize: _txtSize,
                    height: 1.0,
                    fontFamily: 'Sniglet',
                  ),
                ),
              ),
            ],
          ),
        ),

        Positioned(
          right: 15,
          bottom: 15,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),

            transitionBuilder: (child, animation) {
              return FadeTransition(opacity: animation, child: child);
            },

            child: Text(
              reloj.segundo,
              key: ValueKey(reloj.segundo),
              style: TextStyle(
                color: _txtColor,
                fontSize: _txtSizeAdd,
                height: 1.0,
                fontFamily: 'Sniglet',
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _MenuTemas extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey.shade900,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 5,
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(10),
            ),
          ),

          const Text(
            "Temas",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          Wrap(
            spacing: 15,
            children: [
              _temaItem("Claro", Colors.white, AppTheme.light, context),
              _temaItem("Oscuro", Colors.black, AppTheme.dark, context),
              _temaItem("Retro", Colors.lightGreen, AppTheme.retro, context),
              _temaItem("Tema 4", Colors.orange, AppTheme.light, context),
            ],
          ),
        ],
      ),
    );
  }

  Widget _temaItem(
    String nombre,
    Color color,
    AppTheme theme,
    BuildContext context,
  ) {
    return GestureDetector(
      onTap: () {
        print(nombre);
        Provider.of<ThemeProvider>(context, listen: false).setTheme(theme);
        Navigator.pop(context); // cerrar el menú
      },
      child: Column(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            nombre,
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
