import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:tasbih_etekaf/components/missbaha_space/dialog_add.dart';
import 'package:tasbih_etekaf/components/widget/my_button.dart';
import 'package:tasbih_etekaf/pages/saved_zekr.dart';
import 'package:tasbih_etekaf/pages/zekr_category.dart';
import 'package:tasbih_etekaf/ui/my_colors.dart';
import 'package:tasbih_etekaf/ui/textstyle.dart';

class SideBtns extends StatefulWidget {
  final Function(String, int) onDhikrSelected;

  const SideBtns({super.key, required this.onDhikrSelected});

  @override
  State<SideBtns> createState() => _SideBtnsState();
}

class _SideBtnsState extends State<SideBtns> {
  String dhikrName = '';
  int dhikrCount = 0;

  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  bool _isMenuOpen = false;

  void _openMenu() {
    if (_isMenuOpen) return;

    final overlay = Overlay.of(context);

    _overlayEntry = OverlayEntry(
      builder: (context) => Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: _closeMenu,
              child: const SizedBox.expand(),
            ),
          ),
          CompositedTransformFollower(
            link: _layerLink,
            showWhenUnlinked: false,
            offset: const Offset(-40, 50), // المسافة من الزر
            child: Stack(
              alignment: Alignment.topCenter,
              clipBehavior: Clip.none,
              children: [
                // الفقاعة
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      margin: EdgeInsets.only(bottom: 5),
                      decoration: BoxDecoration(
                          color: AppColors.cardColor(context),
                          borderRadius: BorderRadius.circular(100)),
                      child: GestureDetector(
                        onTap: _closeMenu,
                        child: Icon(
                          Icons.close_rounded,
                          size: 20,
                          color: Colors.red[300],
                        ),
                      ),
                    ),
                    Material(
                      borderRadius: BorderRadius.circular(5),
                      color: AppColors.cardColor(context),
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        child: Text(
                          "تمت إضافة الذكر إلى القائمة",
                          style: quoteStyle(15, AppColors.textColor(context)),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );

    overlay.insert(_overlayEntry!);
    setState(() {
      _isMenuOpen = true;
    });
  }

  void _closeMenu() {
    _overlayEntry?.remove();
    _overlayEntry = null;
    setState(() {
      _isMenuOpen = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CompositedTransformTarget(
          link: _layerLink,
          child: myButton(() async {
            final result = await showModalBottomSheet<bool>(
              backgroundColor: Colors.transparent,
              isScrollControlled: true,
              context: context,
              builder: (context) => SingleChildScrollView(
                child: Container(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom,
                  ),
                  child: const DialogAdd(),
                ),
              ),
            );

            if (result == true) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (!_isMenuOpen) _openMenu();
              });
            }
          },
              size: 40,
              Icon(
                FontAwesomeIcons.plus,
                size: 28,
                color: AppColors.accentColor(context),
              ),
              AppColors.cardColor(context)),
        ),
        SizedBox(
          width: 10,
        ),
        myButton(() async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SavedZekr(
                onDelete: (deletedDhikrName) {
                  if (deletedDhikrName == dhikrName) {
                    setState(() {
                      dhikrName = '';
                      dhikrCount = 0;
                    });
                    widget.onDhikrSelected('', 0);
                  }
                },
              ),
            ),
          );
          if (result != null) {
            setState(() {
              dhikrName = result['dhikrName'];
              dhikrCount = result['dhikrCount'];
            });
            widget.onDhikrSelected(dhikrName, dhikrCount);
          }
        },
            size: 40,
            Icon(
              Icons.menu_rounded,
              size: 30,
              color: AppColors.accentColor(context),
            ),
            AppColors.cardColor(context)),
        SizedBox(
          width: 10,
        ),
        myButton(() {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ZekrCategory(),
            ),
          );
        },
            size: 40,
            Image(
                image: const AssetImage("assets/tasbih_icon.png"),
                height: 32,
                color: AppColors.accentColor(context)),
            AppColors.cardColor(context)),
        SizedBox(
          width: 10,
        ),
      ],
    );
  }
}
