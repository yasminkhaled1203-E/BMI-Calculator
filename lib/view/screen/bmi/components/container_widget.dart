import 'package:material_ui/material_ui.dart';
import 'package:task7/view_model/utils/app_color.dart';
class ContainerWidget extends StatelessWidget {
  final Widget? child;
  void Function()? onTap;
  BoxBorder? border ;
  new({super.key,required this.child,this.onTap,this.border});
  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColor.card,
      clipBehavior: Clip.antiAlias,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        splashColor: AppColor.roundButton,
        child: Container(
            height: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
            border: border),
          child: child,
        ),
      ),
    );
  }
}