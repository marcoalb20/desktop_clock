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

    double viewW = MediaQuery.of(context).size.width;

    double imgSize = viewW * 0.45;

    void abrirMenu(BuildContext context) {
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
        abrirMenu(context);
      },
      child: Scaffold(
        backgroundColor: theme.bgColor,
        body: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.0, end: 1.0),
          duration: const Duration(seconds: 1),
          builder: (context, value, child) {
            return Opacity(
              opacity: value,
              child: Transform.translate(
                offset: Offset(0, 20 * (1 - value)),
                child: child,
              ),
            );
          },
          child: Stack(
            children: [
              Positioned.fill(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 600),
                  transitionBuilder: (child, animation) {
                    return FadeTransition(opacity: animation, child: child);
                  },
                  child: SizedBox(
                    height: double.infinity,
                    width: double.infinity,
                    key: ValueKey(theme.bgImage),
                    child: Image.asset(theme.bgImage, fit: BoxFit.cover),
                  ),
                ),
              ),

              SizedBox(
                height: double.infinity,
                width: double.infinity,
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

              if (theme.showExtra)
                Positioned(
                  left: 50,
                  bottom: 0,
                  child: SizedBox(
                    height: imgSize,
                    width: imgSize,
                    child: Image.asset(theme.boxImg, fit: BoxFit.cover),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
