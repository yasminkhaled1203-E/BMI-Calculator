import 'package:material_ui/material_ui.dart';
import 'app_color.dart';
class AppTextstyle {
  static  TextStyle appBar = TextStyle(fontSize: 18, color: AppColor.white,fontWeight: FontWeight.bold);
  static  TextStyle label = TextStyle(fontSize: 18, color: AppColor.grey);
  static  TextStyle number = TextStyle(
    fontSize: 50,
    fontWeight: FontWeight.w900,
    color: AppColor.white,
  );
  static  TextStyle unit = TextStyle(fontSize: 18, color: AppColor.grey);
  static  TextStyle calculate = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.bold,
    color: AppColor.white,
  );
}