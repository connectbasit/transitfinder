import '../index.dart';

class SizeConfig {
  // values accessible anywhere
  static double screenWidth = 0;
  static double screenHeight = 0;
  static double blockSizeHorizontal = 0;
  static double blockSizeVertical = 0;

  static double textMultiplier = 0;
  static double imageSizeMultiplier = 0;
  static double heightMultiplier = 0;
  static double widthMultiplier = 0;

  static bool isPortrait = true;
  static bool isMobilePortrait = false;

  // Prevent repeated init — track last logical size
  static Size? _lastInitLogicalSize;

  // Call this once after first frame, or when layout changes
  static void init(BuildContext context) {
    final mq = MediaQuery.of(context);
    final logicalSize = mq.size;

    // If size hasn't actually changed, skip re-init (cheap guard)
    if (_lastInitLogicalSize == logicalSize) return;
    _lastInitLogicalSize = logicalSize;

    screenWidth = logicalSize.width;
    screenHeight = logicalSize.height;
    isPortrait = mq.orientation == Orientation.portrait;
    isMobilePortrait = screenWidth < 450;

    blockSizeHorizontal = screenWidth / 100.0;
    blockSizeVertical = screenHeight / 100.0;

    textMultiplier = blockSizeVertical;
    imageSizeMultiplier = blockSizeHorizontal;
    heightMultiplier = blockSizeVertical;
    widthMultiplier = blockSizeHorizontal;
  }
}