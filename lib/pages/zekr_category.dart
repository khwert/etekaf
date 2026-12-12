import 'package:flutter/material.dart';
import 'package:tasbih_etekaf/api/model/dhikr_model.dart';
import 'package:tasbih_etekaf/api/dhikr_service.dart';
import 'package:tasbih_etekaf/pages/zekr_details.dart';
import 'package:tasbih_etekaf/ui/my_colors.dart';
import 'package:tasbih_etekaf/ui/textstyle.dart';

class ZekrCategory extends StatelessWidget {
  const ZekrCategory({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backColor(context),
      appBar: AppBar(
        backgroundColor: AppColors.backColor(context),
        title: Text(
          'أذكار اليوم والليلة',
          style: titleStyle(20, AppColors.textColor(context)),
        ),
        centerTitle: true,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      body: FutureBuilder<List<Dhikr>>(
        future: DhikrService().fetchArabicDhikrList(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(
              child: Text(
                'خطأ في جلب البيانات: ${snapshot.error}',
                textAlign: TextAlign.center,
              ),
            );
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('لا توجد أذكار لعرضها.'));
          } else {
            final dhikrs = snapshot.data!;
            return ListView.builder(
              itemCount: dhikrs.length,
              itemBuilder: (context, index) {
                final dhikr = dhikrs[index];
                return Card(
                  elevation: 0,
                  color: AppColors.cardColor(context),
                  margin:
                      const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  child: ListTile(
                    leading: Image(
                        image: const AssetImage("assets/tasbih_icon.png"),
                        height: 35,
                        color: AppColors.accentColor(context)),
                    title: Text(
                      dhikr.title,
                      style: titleStyle(18, AppColors.textColor(context)),
                      textAlign: TextAlign.right,
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: AppColors.accentColor(context),
                    ),
                    onTap: () {
                      print('الرابط المستخدم: "${dhikr.textUrl}"');
                      print('طول الرابط: ${dhikr.textUrl.length}');
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DhikrDetailsScreen(
                            dhikrTitle: dhikr.title,
                            textUrl: dhikr.textUrl,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
