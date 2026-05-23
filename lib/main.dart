import 'package:provider/provider.dart';
import 'package:transit_finder/constants/size_config.dart';
import 'package:transit_finder/home_screen.dart';

import './index.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return MultiProvider(providers: [
      ChangeNotifierProvider(create: (context)=> HeaderSelector()),
    ], child: MaterialApp(
      home: HomeScreen(),
      theme: ThemeData(
          fontFamily: 'Chopin'
      ),
      debugShowCheckedModeBanner: false,
    ),);
  }
}
