import 'package:oncash_partner/utils/common_import.dart';

class AuthEllipticalContainer extends StatelessWidget {
  const AuthEllipticalContainer({super.key});

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    return       Container(
      height: screenHeight * 0.40,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.vertical(
          bottom: Radius.elliptical(
            screenWidth,
            screenHeight * 0.44,
          ),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Image.asset(
            "assets/icon/oncash_logo.png",
            height: screenHeight * 0.05,
            fit: BoxFit.cover,
          ),
          SizedBox(height: screenHeight * 0.1),
          CommonText(
            "Welcome!",
            color: AppColors.whiteColor,
            fontSize: screenWidth * 0.038,
            fontWeight: FontWeight.w500,
          ),
          SizedBox(height: screenHeight * 0.02),
        ],
      ),
    );
  }
}
