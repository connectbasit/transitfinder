import '../index.dart';

class CustomTile extends StatelessWidget {
  const CustomTile({super.key, required this.icon, required this.iconBGColor, required this.iconColor, required this.title, required this.titleColor, required this.bgColor, required this.isElevated,required this.onTap});

  final IconData? icon;
  final Color? iconBGColor;
  final Color? iconColor;
  final String title;
  final Color? titleColor;
  final Color? bgColor;
  final bool isElevated;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        curve: Curves.easeIn,
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.only(left: 2, top: 4, bottom: 4, right: 10),
          margin: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
              boxShadow: [
                isElevated ? BoxShadow(
                    color: backgroundShadowColor,
                    blurRadius: 10,
                    spreadRadius: 1
                ): BoxShadow(color: Colors.transparent)
              ],
              borderRadius: BorderRadius.circular(20),
              color: bgColor
          ),
          child: Row(
            children: [

              CircleAvatar(radius: 14 ,backgroundColor: iconBGColor,child: Icon(icon, color: iconColor, size: 16,),),
              SizedBox(width: SizeConfig.widthMultiplier * 0.4,),
              Text(title, style: TextStyle(fontWeight: FontWeight.w600, color: titleColor, fontSize: SizeConfig.textMultiplier * 2),)

            ],
          )
      ),
    );
  }
}
