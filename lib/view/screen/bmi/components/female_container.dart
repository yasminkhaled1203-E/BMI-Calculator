import 'package:material_ui/material_ui.dart';
import 'package:task7/view_model/utils/app_color.dart';
import 'package:task7/view_model/utils/app_textstyle.dart';
class FemaleContainer extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.female, size: 90, color: AppColor.white),
        SizedBox(height: 15),
        Text('FEMALE', style:AppTextstyle.label ),
      ],
    );
  }
}