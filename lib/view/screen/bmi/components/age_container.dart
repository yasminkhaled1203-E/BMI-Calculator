import 'package:material_ui/material_ui.dart';
import 'package:task7/view_model/utils/app_color.dart';
import 'package:task7/view_model/utils/app_textstyle.dart';
import 'package:task7/view_model/utils/app_icons.dart';
class AgeContainer extends StatefulWidget {
  const new({super.key});

  @override
  State<AgeContainer> createState() => _AgeContainerState();
}

class _AgeContainerState extends State<AgeContainer> {
  int age =28;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('AGE', style: AppTextstyle.label),
        SizedBox(width: 10),
        Text(age.toString(), style: AppTextstyle.number),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: (){
              setState(() {
                age--;
              });
            }, child:AppIcons.minus,style: ElevatedButton.styleFrom(
              shape: CircleBorder(), backgroundColor: AppColor.roundButton,fixedSize: const Size(50, 50),),
            ),
            ElevatedButton(onPressed: (){
              setState(() {
                age++;
              });
            }, child:AppIcons.plus,style: ElevatedButton.styleFrom(
              shape: CircleBorder(), backgroundColor: AppColor.roundButton,fixedSize: const Size(50, 50),),
            ),
          ],
        )
      ],
    );
  }
}