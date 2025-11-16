import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tasbih_etekaf/components/missbaha_space/app_body.dart';
import 'package:tasbih_etekaf/components/missbaha_space/side_btns.dart';
import 'package:tasbih_etekaf/ui/my_colors.dart';
import 'package:tasbih_etekaf/ui/textstyle.dart';

class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String dhikrName = '';
  int tesbihCount = 0;
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final background = AppColors.backColor(context);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      SystemChrome.setSystemUIOverlayStyle(
        SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          systemNavigationBarColor: background,
          systemNavigationBarDividerColor: background,
          statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
          systemNavigationBarIconBrightness:
              isDark ? Brightness.light : Brightness.dark,
        ),
      );
    });

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: AppColors.backColor(context),
        title: Text(
          "اعتكاف",
          style: titleStyle(40, AppColors.cardColor(context)),
        ),
        actions: [
          SideBtns(
            onDhikrSelected: (selectedName, selectedCount) {
              setState(() {
                dhikrName = selectedName;
                tesbihCount = selectedCount;
              });
            },
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          physics: NeverScrollableScrollPhysics(),
          child: AppBody(
            dhikrName: dhikrName,
          ),
        ),
      ),
    );
  }
}
