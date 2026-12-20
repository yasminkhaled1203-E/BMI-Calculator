import 'package:material_ui/material_ui.dart';
import 'package:task7/view_model/utils/app_color.dart';
import 'package:task7/view_model/utils/app_textstyle.dart';
class MaleContainer extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.male, size: 90, color: AppColor.white),
        SizedBox(height: 15),
        Text('MALE', style: AppTextstyle.label),
      ],
    );
  }
}