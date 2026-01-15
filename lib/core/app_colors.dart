
import 'package:flutter/material.dart';

class AppColors {
  
  static const Color primary = Color(0xFF907396); // Bright purple accent
    static const Color primaryAccent = Color(0xFFB586BE); // Bright purple accent
    static const Color statusSelected = Color(0xFFA964E0); // Bright purple accent
    static const Color disabledIcon = Color(0xFF9E9E9E); // Bright purple accent
    static const Color bordercolor = Color(0xFFFFFFFF);
    static const Color waveColor = Color(0xFF733D9E);
    static const Color toolTipTextColor = Color(0xFF424242);
    static const Color bottomNavColor = Color(0xFF2B2536);
    static const Color activeChartType = Color(0xFF8000E7);
    static const Color tilesColor = Color(0xFFFFF8F8);
    static const Color inactiveBarColor = Color(0xFF6C00C3);
    static const Color activeBarColor = Color(0xFFA22EFF);
    static const Color hydrationSourceCard = Color(0xFF6A576D);
     



  static const Color secondaryAccent = Color(0xFF6C4AC8); // Darker accent
  static const Color colorWhite = Colors.white;
  static const Color greyText = Color(0xFFB0A8C1);
  static const Color unselectedStatus = Color(0xFF212121);
  static const Color navShade = Color(0xFFB182BA);


  static const LinearGradient background = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [
    Color(0xFFB586BE),
    Color(0xFF131313),
  ],
);
   static const LinearGradient areaBackgroundColor = LinearGradient(
      begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [
    Color(0xFF0085FF),
    Color(0xFF2D6497),
  ],
  stops: [0.50,0.0]
   );
 static const LinearGradient navBorderColor = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.topRight,
  colors: [
    Color(0xFF3F3F3F),
    Color(0xFFFFFFFF),
  ],
);
static const LinearGradient water = LinearGradient(
  begin: Alignment.bottomRight,
  end: Alignment.bottomLeft,
  colors: [
      Color(0xFF104B80),
    Color(0xFF104B80),
    
    Color(0xFF8EC6F9),
   
  ],
  stops: [0.40,0.0,1]
);


  

  static const Color waterBlue = Color(0xFF4FACFE);
  static const LinearGradient foodGreen = LinearGradient(
  begin: Alignment.bottomRight,
  end: Alignment.bottomLeft,
  colors: [
    Color(0xFF81CC72),
    Color(0xFF81CC72),
  ],
);
}
