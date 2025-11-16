import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:tasbih_etekaf/api/model/dhikr_details_model.dart';
import 'package:tasbih_etekaf/api/model/dhikr_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DhikrService {
  final String mainUrl = 'https://hisnmuslim.com/api/husn.json';

  Future<List<Dhikr>> fetchArabicDhikrList() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();

      final cachedData = prefs.getString("cached_dhikr_list");
      if (cachedData != null) {
        print(" تحميل البيانات من التخزين المحلي");
        final decoded = json.decode(cachedData);
        final list = decoded.map<Dhikr>((e) => Dhikr.fromJson(e)).toList();
        return list;
      }

      print("جلب البيانات من الإنترنت...");
      final mainResponse = await http.get(Uri.parse(mainUrl));

      if (mainResponse.statusCode != 200) {
        throw Exception("فشل في تحميل الملف الرئيسي");
      }

      final mainData = json.decode(mainResponse.body);
      final mainList = mainData['MAIN'] as List;

      final arabicEntry = mainList.firstWhere(
        (entry) => entry['LANGUAGE'] == 'العربية',
        orElse: () => null,
      );

      if (arabicEntry == null) {
        throw Exception("لا يوجد رابط للأذكار العربية");
      }

      final arabicUrl = arabicEntry['LANGUAGE_URL'];

      final dhikrResponse = await http.get(Uri.parse(arabicUrl));

      if (dhikrResponse.statusCode != 200) {
        throw Exception("فشل تحميل قائمة الأذكار العربية");
      }

      final dhikrData = json.decode(dhikrResponse.body);
      final arabicDhikrList = dhikrData['العربية'] as List;

      // 3. تحويل البيانات
      final dhikrList =
          arabicDhikrList.map<Dhikr>((e) => Dhikr.fromJson(e)).toList();

      // 4. حفظ البيانات محليًا
      await prefs.setString(
        "cached_dhikr_list",
        json.encode(arabicDhikrList),
      );

      print(" تم حفظ البيانات محليًا للاستخدام بدون إنترنت");

      return dhikrList;
    } catch (e) {
      print("خطأ: $e");
      return [];
    }
  }

  Future<DhikrDetails> fetchDhikrDetails(String textUrl) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    final key = "dhikr_details_$textUrl";

    // 1. فحص التخزين المحلي
    if (prefs.containsKey(key)) {
      print("تحميل تفاصيل الذكر من التخزين المحلي");
      final cached = prefs.getString(key)!;
      return DhikrDetails.fromJson(json.decode(cached));
    }

    // 2. جلب من الإنترنت
    print(" جلب تفاصيل الذكر من الإنترنت...");
    final response = await http.get(Uri.parse(textUrl));

    if (response.statusCode != 200) {
      throw Exception("فشل تحميل التفاصيل");
    }

    final data = json.decode(response.body);

    // 3. الحفظ محليًا
    await prefs.setString(key, json.encode(data));

    print("حفظ تفاصيل الذكر محليًا");

    return DhikrDetails.fromJson(data);
  }
}
