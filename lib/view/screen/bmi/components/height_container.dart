import 'package:material_ui/material_ui.dart';
import 'package:task7/view_model/utils/app_color.dart';
import 'package:task7/view_model/utils/app_textstyle.dart';
class HeightContainer extends StatefulWidget {
  const new({super.key});
  State<HeightContainer> createState() => _HeightContainer();}
class _HeightContainer extends State<HeightContainer>{
  double height =180.00;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('HEIGHT', style: AppTextstyle.label),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(height.toStringAsFixed(2), style: AppTextstyle.number,),
             Text('cm', style: AppTextstyle.unit),
          ],
        ),
        Slider(value:height ,onChanged: (value) {
          setState(() {
                      height = value;
                    });

        }, min: 120,max: 220,activeColor: AppColor.white,
          inactiveColor: AppColor.grey,
          thumbColor: AppColor.button,)
      ],
    );
  }
}