import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:tasbih_etekaf/components/missbaha_space/dialog_add.dart';
import 'package:tasbih_etekaf/components/widget/my_button.dart';
import 'package:tasbih_etekaf/ui/my_colors.dart';
import 'package:tasbih_etekaf/provider/dhikr_provider.dart';
import 'package:tasbih_etekaf/ui/textstyle.dart';

class SavedZekr extends StatelessWidget {
  final Function(String)? onDelete;
  const SavedZekr({super.key, this.onDelete});

  @override
  Widget build(BuildContext context) {
    final dhikrProvider = Provider.of<DhikrProvider>(context);
    final entries =
        dhikrProvider.dhikrCounts.entries.toList().reversed.toList();
    return Scaffold(
        backgroundColor: AppColors.backColor(context),
        appBar: AppBar(
          backgroundColor: AppColors.backColor(context),
          title: Text(
            "الأذكار المحفوظة",
            style: titleStyle(20, AppColors.textColor(context)),
          ),
          centerTitle: true,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          actions: [
            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: myButton(() {
                showModalBottomSheet(
                    backgroundColor: Colors.transparent,
                    isScrollControlled: true,
                    context: context,
                    builder: (context) => SingleChildScrollView(
                        child: Container(
                            padding: EdgeInsets.only(
                                bottom:
                                    MediaQuery.of(context).viewInsets.bottom),
                            child: const DialogAdd())));
              },
                  size: 40,
                  Icon(
                    FontAwesomeIcons.plus,
                    size: 28,
                    color: AppColors.accentColor(context),
                  ),
                  AppColors.cardColor(context)),
            ),
          ],
          iconTheme: IconThemeData(color: AppColors.textColor(context)),
        ),
        body: dhikrProvider.dhikrCounts.isEmpty
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 200),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image(
                          image: const AssetImage("assets/tasbih_icon.png"),
                          height: 70,
                          color: AppColors.accentColor(context)),
                      const SizedBox(
                        height: 30,
                      ),
                      Text(
                        "لم يتم إضافة أي ذكر بعد!",
                        style: quoteStyle(30, AppColors.textColor(context)),
                      ),
                    ],
                  ),
                ),
              )
            : ListView.separated(
                itemCount: dhikrProvider.dhikrCounts.length,
                itemBuilder: (context, index) {
                  final entry = entries[index];
                  return ListTile(
                    onTap: () {
                      Navigator.pop(context, {
                        'dhikrName': entry.key,
                        'dhikrCount': entry.value,
                      });
                    },
                    title: Text(
                      entry.key,
                      style: quoteStyle(20, AppColors.textColor(context)),
                    ),
                    subtitle: Text(
                      'العدد:  ${entry.value}',
                      style: numFont(
                          12,
                          AppColors.textColor(context).withValues(alpha: 0.6),
                          0),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(
                            FontAwesomeIcons.plus,
                            color: AppColors.primaryColor(context),
                            size: 25,
                          ),
                          onPressed: () {
                            dhikrProvider.updateDhikrCount(entry.key);
                          },
                        ),
                        IconButton(
                          icon: Icon(
                            Icons.restart_alt_outlined,
                            color: AppColors.accentColor(context),
                            size: 30,
                          ),
                          onPressed: () {
                            dhikrProvider.resetDhikrCount(entry.key);
                          },
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.delete,
                            color: Colors.redAccent,
                            size: 26,
                          ),
                          onPressed: () {
                            dhikrProvider.deleteDhikr(entry.key);
                            if (onDelete != null) onDelete!(entry.key);
                          },
                        ),
                      ],
                    ),
                  );
                },
                separatorBuilder: (context, index) => Divider(
                  color: AppColors.accentColor(context).withValues(alpha: 0.5),
                ),
              ));
  }
}
