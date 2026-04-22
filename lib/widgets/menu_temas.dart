import 'package:desktop_clock/providers/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MenuTemas extends StatelessWidget {
  const MenuTemas({super.key});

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
              _temaItem(
                "Claro",
                Colors.white,
                'assets/images/icon/icon-light.png',
                AppTheme.light,
                context,
              ),
              _temaItem(
                "Oscuro",
                Colors.black,
                'assets/images/icon/icon-dark.png',
                AppTheme.dark,
                context,
              ),
              _temaItem(
                "Retro",
                Colors.lightGreen,
                'assets/images/icon/icon-retro.png',
                AppTheme.retro,
                context,
              ),
              _temaItem(
                "Snoopy",
                Color.fromRGBO(146, 189, 194, 1),
                'assets/images/icon/icon-snoopy.png',
                AppTheme.snoopy,
                context,
              ),
              _temaItem(
                "Kirby",
                Color.fromRGBO(254, 210, 223, 1),
                'assets/images/icon/icon-kirby.png',
                AppTheme.kirby,
                context,
              ),
              _temaItem(
                "Cat",
                Color.fromRGBO(255, 225, 120, 1),
                'assets/images/icon/icon-cat.png',
                AppTheme.cat,
                context,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _temaItem(
    String nombre,
    Color color,
    String image,
    AppTheme theme,
    BuildContext context,
  ) {
    return GestureDetector(
      onTap: () {
        Provider.of<ThemeProvider>(context, listen: false).setTheme(theme);
        Navigator.pop(context);
      },
      child: Container(
        margin: EdgeInsets.all(5),
        child: Column(
          children: [
            Container(
              width: 50,
              height: 50,
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Image.asset(image),
            ),
            const SizedBox(height: 8),
            Text(
              nombre,
              style: const TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
