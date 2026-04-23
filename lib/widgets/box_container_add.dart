import 'package:desktop_clock/providers/theme_provider.dart';
import 'package:desktop_clock/providers/timer_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:auto_size_text/auto_size_text.dart';

class BoxContainerAdd extends StatelessWidget {
  const BoxContainerAdd({super.key});

  @override
  Widget build(BuildContext context) {
    double viewW = MediaQuery.of(context).size.width;
    double boxSize = viewW * 0.7;

    final reloj = context.watch<TimerProvider>();
    final theme = Provider.of<ThemeProvider>(context);

    return Stack(
      children: [
        AnimatedContainer(
          duration: Duration(milliseconds: 400),
          height: boxSize,
          width: boxSize,
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: theme.bgBoxColor,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: double.infinity,
                child: AnimatedSwitcher(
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

                  child: AnimatedDefaultTextStyle(
                    duration: Duration(milliseconds: 200),
                    style: TextStyle(
                      color: theme.txtColor,
                      fontSize: theme.txtDateSize,
                      height: 1.0,
                      fontFamily: theme.boxFont,
                    ),
                    child: Text(
                      reloj.nombreDia,
                      key: ValueKey(reloj.nombreDia),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: AnimatedSwitcher(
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

                    child: AutoSizeText(
                      key: ValueKey(reloj.minuto),
                      reloj.minuto,
                      maxLines: 1,
                      style: TextStyle(
                        color: theme.txtColor,
                        fontSize: theme.txtHourMinuteSize,
                        height: 1.0,
                        fontFamily: theme.boxFont,
                      ),
                    ),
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
                color: theme.txtColor,
                fontSize: theme.txtDateSize,
                height: 1.0,
                fontFamily: theme.boxFont,
              ),
            ),
          ),
        ),

        Positioned(
          top: 0,
          left: 0,
          right: 0,
          bottom: 0,
          child: Center(
            child: AnimatedContainer(
              duration: Duration(milliseconds: 400),
              width: boxSize,
              height: 5,
              color: theme.bgColor,
            ),
          ),
        ),
      ],
    );
  }
}
