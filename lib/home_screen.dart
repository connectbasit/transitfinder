
import 'package:provider/provider.dart';

import './index.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {


    final List<IconData> iconSet = [Iconsax.home_1, Iconsax.document, Iconsax.wallet, Iconsax.settings];
    final List<String> iconTitle = ["Dashboard", "Activity", "Wallet", "Settings"];

    return Scaffold(
      backgroundColor: primaryColor,
      body: Container(
        width: SizeConfig.screenWidth * 1,
        height: SizeConfig.screenHeight * 1,
        margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
        child: Column(
          children: [

            // Header
            SizedBox(
              width: SizeConfig.screenWidth * 1,
              height: SizeConfig.screenHeight * 0.08,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [

                  Row(
                    children: [
                      Text('Transit Finder.', style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: SizeConfig.textMultiplier * 3
                      ),)
                    ],
                  ),

                  Row(
                    children: List.generate(iconTitle.length, (index) {
                      return Selector<HeaderSelector, int>(builder: (context, value, child) {
                        return CustomTile(
                          onTap: (){
                            Provider.of<HeaderSelector>(context, listen: false).changeCurrentActive(index);
                          },
                          isElevated: index == value ? true: false,
                          icon: iconSet[index],
                          title: iconTitle[index],
                          iconBGColor: index == value ? secondaryColor : primaryColor,
                          iconColor: index == value ? primaryColor : textColorLight,
                          titleColor: index == value ? textColorDark : textColorLight,
                          bgColor: index == value ? primaryColor : backgroundColor,
                        );
                      }, selector: (_, tab) => tab.currentActive,);
                    },),
                  ),
                  
                  Row(
                    children: [
                      CircleAvatar(radius: 20 ,backgroundColor: backgroundColor,child: Icon(Iconsax.message1, color: textColorLight, size: 18,),),
                      SizedBox(width: SizeConfig.widthMultiplier * 0.2,),
                      CircleAvatar(radius: 20 ,backgroundColor: backgroundColor,child: Icon(Iconsax.notification, color: textColorLight, size: 18,),),
                    ],
                  )


                ],
              ),
            ),

            SizedBox(height: SizeConfig.heightMultiplier * 4,),

            SizedBox(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [

                  // Options
                  SizedBox(
                    width: SizeConfig.screenWidth * 0.04,
                    height: SizeConfig.screenHeight * 0.85,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(height: SizeConfig.heightMultiplier * 1,),

                        CircleAvatar(backgroundColor: backgroundColor,child: Icon(Iconsax.menu_1, color: textColorLight,),),

                        SizedBox(height: SizeConfig.heightMultiplier * 10,),

                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 6),
                          height: SizeConfig.screenHeight * 0.35,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: backgroundColor
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              CircleAvatar(backgroundColor: primaryColor,child: Icon(Iconsax.search_normal, color: textColorLight,),),
                              CircleAvatar(backgroundColor: primaryColor,child: Icon(Iconsax.share, color: textColorLight,),),
                              CircleAvatar(backgroundColor: primaryColor,child: Icon(Iconsax.calendar, color: textColorLight,),),
                              CircleAvatar(backgroundColor: primaryColor,child: Icon(Iconsax.favorite_chart, color: textColorLight,),),
                              CircleAvatar(backgroundColor: primaryColor,child: Icon(Iconsax.shield, color: textColorLight,),),
                            ],
                          ),
                        ),

                        SizedBox(height: SizeConfig.heightMultiplier * 20,),

                        CircleAvatar(backgroundColor: backgroundColor,child: Icon(Iconsax.logout, color: textColorLight,),),
                      ],
                    ),
                  ),

                  SizedBox(width: SizeConfig.widthMultiplier * 1,),

                  SizedBox(
                    width: SizeConfig.screenWidth * 0.89,
                    height: SizeConfig.screenHeight * 0.85,
                    child: Column(
                      children: [

                        // Greetings
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [

                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Welcome Back, Abdul Basit Ali.', style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: textColorDark,
                                    fontSize: SizeConfig.textMultiplier * 3.4
                                ),),
                                Text('Manage user, vehicles, stops and routes', style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: textColorLight,
                                    fontSize: SizeConfig.textMultiplier * 1.6
                                ),),
                              ],
                            ),

                            Row(
                              children: [
                                CustomTile(icon: Iconsax.filter, iconBGColor: primaryColor, iconColor: secondaryColor, title: "Filter", titleColor: textColorDark, bgColor: primaryColor, isElevated: true, onTap: (){}),
                                SizedBox(width: SizeConfig.widthMultiplier * 0.1,),
                                CustomTile(icon: Iconsax.import, iconBGColor: primaryColor, iconColor: secondaryColor, title: "Exports", titleColor: textColorDark, bgColor: primaryColor, isElevated: true, onTap: (){}),
                                SizedBox(width: SizeConfig.widthMultiplier * 0.1,),
                                CustomTile(icon: Iconsax.add, iconBGColor: accentColor, iconColor: primaryColor, title: "Add Card", titleColor: textColorAccent, bgColor: accentColor, isElevated: true, onTap: (){}),
                              ],
                            )
                          ],
                        ),

                        SizedBox(height: SizeConfig.heightMultiplier * 4,),

                        // Graphs
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [

                            Container(
                              width: SizeConfig.screenWidth * 0.3,
                              height: SizeConfig.screenHeight * 0.4,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: backgroundColor,
                              ),
                            ),

                            Container(
                              width: SizeConfig.screenWidth * 0.56,
                              height: SizeConfig.screenHeight * 0.4,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: backgroundColor,
                              ),
                            ),

                          ],
                        ),

                        SizedBox(height: SizeConfig.heightMultiplier * 2,),

                        // History
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            Container(
                              width: SizeConfig.screenWidth * 0.15,
                              height: SizeConfig.screenHeight * 0.2,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: backgroundColor,
                              ),
                            ),

                            Container(
                              width: SizeConfig.screenWidth * 0.15,
                              height: SizeConfig.screenHeight * 0.2,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: backgroundColor,
                              ),
                            ),

                            Container(
                              width: SizeConfig.screenWidth * 0.56,
                              height: SizeConfig.screenHeight * 0.3,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                                color: backgroundColor,
                              ),
                            ),

                          ],
                        )
                      ],
                    ),
                  )

                ],
              ),
            )
          ],
        ),
      )
    );
  }
}
