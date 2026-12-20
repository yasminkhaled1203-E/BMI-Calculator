import 'package:material_ui/material_ui.dart';
import 'package:task7/view_model/utils/app_color.dart';
import 'package:task7/view_model/utils/app_textstyle.dart';
import 'package:task7/view_model/utils/app_icons.dart';
class WeightContainer extends StatefulWidget {
  const new({super.key});

  @override
  State<WeightContainer> createState() => _WeightContainerState();
}

class _WeightContainerState extends State<WeightContainer> {
  int weight =60;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('WEIGHT', style: AppTextstyle.label),
        SizedBox(width: 10),
        Text(weight.toString(), style: AppTextstyle.number),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: (){
              setState(() {
                              weight--;
                            });
            }, child:AppIcons.minus,style: ElevatedButton.styleFrom(
              shape: CircleBorder(), backgroundColor: AppColor.roundButton,fixedSize: const Size(50, 50)),
            ),
            ElevatedButton(onPressed: (){
              setState(() {
              weight++;
            });}, child:AppIcons.plus,style: ElevatedButton.styleFrom(
              shape: CircleBorder(), backgroundColor: AppColor.roundButton,fixedSize: const Size(50, 50),),
            ),
          ],
        )
      ],
    );
  }
}