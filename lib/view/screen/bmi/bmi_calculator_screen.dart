import 'package:material_ui/material_ui.dart';
import 'package:task7/view/screen/bmi/components/age_container.dart';
import 'package:task7/view/screen/bmi/components/container_widget.dart';
import 'package:task7/view/screen/bmi/components/female_container.dart';
import 'package:task7/view/screen/bmi/components/height_container.dart';
import 'package:task7/view/screen/bmi/components/male_container.dart';
import 'package:task7/view/screen/bmi/components/weight_container.dart';
import 'package:task7/view_model/utils/app_color.dart';
import 'package:task7/view_model/utils/app_textstyle.dart';

class BmiCalculator extends StatefulWidget {
  const BmiCalculator({super.key});

  @override
  State<BmiCalculator> createState() => _BmiCalculatorState();
}

class _BmiCalculatorState extends State<BmiCalculator> {
  bool ismale = true;
  bool? isselected ;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
        home: Scaffold(
          backgroundColor: AppColor.background,
          appBar: AppBar(
            backgroundColor: AppColor.background,
            centerTitle: true,
            title: Text('BMI CALCULATOR', style: AppTextstyle.appBar),
          ),
          body: Padding(
                padding: const EdgeInsets.all(13),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                       Column(
                          children: [
                               Padding(
                                 padding: const EdgeInsets.only(bottom: 13),
                                   child: Row(
                                      children: [
                                        Expanded(
                                            child:  ContainerWidget(onTap: (){
                                              setState(() {
                                                isselected = ismale;
                                              });
                                            },border: (isselected??false)? Border.all(color: AppColor.button):null,child: MaleContainer(),)),
                                        SizedBox(width: 26),
                                        Expanded(child: ContainerWidget(onTap: (){
                                        setState(() {
                                        isselected = !ismale;
                                        });
                                        },border: !(isselected??false)? Border.all(color: AppColor.button):null,child: FemaleContainer(),)),
                                      ],
                                    ),
                            ),

                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 13),
                              child: ContainerWidget(child: HeightContainer()),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 13),
                              child: Row(
                                children: [
                                  Expanded(child: ContainerWidget(child: WeightContainer())),
                                  SizedBox(width: 26),
                                  Expanded(child: ContainerWidget(child: AgeContainer())),
                                ],
                              ),
                            ),
                            SizedBox(height: 26),
                          ],
                        ),

                    SafeArea(
                      child: SizedBox(width: double.infinity,
                          height: 80,
                          child: ElevatedButton(onPressed: (){},style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), backgroundColor: AppColor.button,),
                              child: Text('CALCULATE', style: AppTextstyle.calculate))),
                    )
                  ],
                ),
              ),
        )

    );
        }
}