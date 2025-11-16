import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tasbih_etekaf/components/widget/my_button.dart';
import 'package:tasbih_etekaf/components/missbaha_space/tasbih_head.dart';
import 'package:tasbih_etekaf/provider/dhikr_provider.dart';
import 'package:tasbih_etekaf/ui/my_colors.dart';
import 'package:tasbih_etekaf/ui/textstyle.dart';

class AppBody extends StatefulWidget {
  final String dhikrName;
  const AppBody({
    super.key,
    required this.dhikrName,
  });

  @override
  State<AppBody> createState() => _AppBodyState();
}

class _AppBodyState extends State<AppBody> {
  int tesbihCountToHabba = 0;
  int tesbihCount = 0;

  static const int totalHabbas = 12;
  final double circleRadius = 130.0;
  final double beadRadius = 30;
  void moveForward() {
    setState(() {
      tesbihCountToHabba = (tesbihCountToHabba + 1) % totalHabbas;
      tesbihCount++;
    });
  }

  void moveBackward() {
    setState(() {
      tesbihCountToHabba = (tesbihCountToHabba - 1 + totalHabbas) % totalHabbas;
      if (tesbihCount > 0) {
        tesbihCount--;
      }
    });
  }

  void resetCount() {
    setState(() {
      tesbihCount = 0;
      tesbihCountToHabba = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final dhikrProvider = Provider.of<DhikrProvider>(context);
    final bool useProvider = widget.dhikrName.isNotEmpty;

    final int currentCount = useProvider
        ? dhikrProvider.dhikrCounts[widget.dhikrName] ?? 0
        : tesbihCount;
    final dhikrCount = dhikrProvider.dhikrCounts[widget.dhikrName] ?? 0;
    final Color baseColor =
        AppColors.accentColor(context).withValues(alpha: 0.6);
    final Color activeColor = AppColors.accentColor(context);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
          child: Text(
            useProvider ? widget.dhikrName : "",
            textAlign: TextAlign.center,
            style: quoteStyle(25, AppColors.textColor(context)),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Stack(
          children: [
            SizedBox(
              width: circleRadius * 2 + beadRadius * 2 + 16,
              height: circleRadius * 2 + beadRadius * 2 + 16,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // الدائرة الخلفية والعداد
                  Container(
                    width: circleRadius * 2,
                    height: circleRadius * 2,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color:
                          AppColors.cardColor(context).withValues(alpha: 0.5),
                      border: Border.all(
                        color: AppColors.accentColor(context)
                            .withValues(alpha: 0.5),
                        width: 2,
                      ),
                    ),
                    child: Stack(
                      children: [
                        Text(
                          "000000",
                          style: numFont(50, AppColors.cardColor(context), 3),
                        ),
                        Text(
                          widget.dhikrName.isEmpty
                              ? tesbihCount.toString()
                              : dhikrCount.toString(),
                          style: numFont(50, activeColor, 3),
                        ),
                      ],
                    ),
                  ),

                  // الحبات
                  ...List.generate(totalHabbas, (index) {
                    final angle =
                        2 * math.pi * index / totalHabbas - math.pi / 2;
                    final isActive = index == currentCount % totalHabbas;

                    final double x = circleRadius * math.cos(angle);
                    final double y = circleRadius * math.sin(angle);

                    return Transform.translate(
                      offset: Offset(x, y),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        curve: Curves.easeOut,
                        width: isActive ? beadRadius * 2.3 : beadRadius * 2,
                        height: isActive ? beadRadius * 2.3 : beadRadius * 2,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: isActive ? activeColor : baseColor,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.transparent,
                              blurRadius: isActive ? 12 : 6,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
        const TasbihHead(),
        Padding(
          padding: const EdgeInsets.only(top: 30, bottom: 0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              myButton(() {
                if (useProvider) {
                  dhikrProvider.resetDhikrCount(widget.dhikrName);
                } else {
                  resetCount();
                }
              },
                  Icon(Icons.restart_alt_outlined,
                      size: 35, color: AppColors.cardColor(context)),
                  AppColors.accentColor(context),
                  size: 70),
              myButton(() {
                if (useProvider) {
                  dhikrProvider.updateDhikrCount(widget.dhikrName);
                } else {
                  moveForward();
                }
              },
                  Container(
                    decoration: BoxDecoration(
                        color: AppColors.accentColor(context),
                        borderRadius:
                            const BorderRadius.all(Radius.circular(100))),
                  ),
                  AppColors.accentColor(context),
                  size: 120),
              myButton(() {
                if (useProvider) {
                  dhikrProvider.decrementDhikrCount(widget.dhikrName);
                } else {
                  moveBackward();
                }
              },
                  Icon(Icons.backspace,
                      size: 30, color: AppColors.cardColor(context)),
                  AppColors.accentColor(context),
                  size: 70),
            ],
          ),
        ),
      ],
    );
  }
}
