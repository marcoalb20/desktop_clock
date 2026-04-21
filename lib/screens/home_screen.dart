import 'package:desktop_clock/providers/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:desktop_clock/widgets/widgets.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context);

    void _abrirMenu(BuildContext context) {
      showModalBottomSheet(
        context: context,
        backgroundColor: Colors.transparent,
        builder: (context) {
          return MenuTemas();
        },
      );
    }

    return GestureDetector(
      onTap: () {
        print('Tocando pantalla');
        _abrirMenu(context);
      },
      child: Scaffold(
        backgroundColor: theme.bgColor,
        body: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(theme.bgImage, fit: BoxFit.cover),
            ),

            SizedBox(
              height: double.infinity,
              width: double.infinity,

              // color: Colors.red,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  BoxContainer(),
                  SizedBox(height: 20),
                  BoxContainerAdd(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
