import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../core/app_colors.dart';

class CustomBottomNavBar extends StatefulWidget {
  const CustomBottomNavBar({super.key});

  @override
  State<CustomBottomNavBar> createState() => _CustomBottomNavBarState();
}

class _CustomBottomNavBarState extends State<CustomBottomNavBar> {
  int _selectedIndex = 1; // Default to Analysis tab

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(8.w, 8.h, 8.w, 16.h), // bottom spacing
      child: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.topRight,
            colors: [Color(0xFF3F3F3F), Color(0xFFFFFFFF)],
          ),
          borderRadius: BorderRadius.circular(90.r),
        ),
        padding: EdgeInsets.all(1.w),
        child: Container(
          height: 88.h,
          decoration: BoxDecoration(
            color: AppColors.bottomNavColor,
            borderRadius: BorderRadius.circular(89.r),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(Icons.home_filled, "Home", 0),
                _buildNavItem(Icons.analytics_rounded, "Analysis", 1),
                _buildNavItem(Icons.emoji_events, "Goals", 2),
                _buildNavItem(Icons.settings, "Settings", 3),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    final isSelected = _selectedIndex == index;

    return GestureDetector(
      onTap: () => _onItemTapped(index),
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 82.w,
            height: 60.w,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isSelected
                  ? const Color(0xFFB182BA) // PURE pink
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(48.r),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: const Color(0xFF2D1B31).withOpacity(0.45),
                        offset: const Offset(0, 6),
                        blurRadius: 10,
                        spreadRadius: -3,
                      ),
                    ]
                  : [],
            ),

            // 👇 THIS is the missing piece (inner bottom tint)
            foregroundDecoration: isSelected
                ? BoxDecoration(
                    borderRadius: BorderRadius.circular(48.r),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.transparent,
                        const Color(0xFF2D1B31).withOpacity(0.70),
                      ],
                      stops: const [0.55, 0.75,2.0],
                    ),
                  )
                : null,

            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  icon,
                  color: isSelected ? Colors.white : AppColors.greyText,
                  size: 24.sp,
                ),
                SizedBox(height: 4.h),
                Text(
                  label,
                  style: TextStyle(
                    color: isSelected ? Colors.white : AppColors.greyText,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
