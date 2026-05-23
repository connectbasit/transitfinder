
import '../index.dart';

class HeaderSelector extends ChangeNotifier{
  int currentActive = 0;

  changeCurrentActive(int current){
    currentActive = current;
    notifyListeners();
  }
}