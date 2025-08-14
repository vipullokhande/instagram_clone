import 'package:flutter/material.dart';
import 'package:instagram_clone/common/widgets/app_colors.dart';
import 'package:instagram_clone/common/widgets/common_button.dart';
import 'package:instagram_clone/common/widgets/text_widget.dart';
import 'package:instagram_clone/common/widgets/vertical_space.dart';
import 'package:instagram_clone/resources/dark_mode.dart';
import 'package:instagram_clone/screens/login_screen.dart';
import 'package:provider/provider.dart';

class SwitchAccountScreen extends StatefulWidget {
  const SwitchAccountScreen({super.key});

  @override
  State<SwitchAccountScreen> createState() => _SwitchAccountScreenState();
}

class _SwitchAccountScreenState extends State<SwitchAccountScreen> {
  @override
  Widget build(BuildContext context) {
    bool isDark = Provider.of<DarkMode>(context, listen: true).isDark;
    return Scaffold(
      backgroundColor: isDark ? AppColors.black : AppColors.white,
      body: Column(
        children: [
          VerticalSpace(240),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 96),
            child: Image.asset(
              "assets/images/insta_text.png",
              color: isDark ? AppColors.white : AppColors.black,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 96,
            ).copyWith(top: 52),
            child: Column(
              children: [
                ClipOval(
                  child: Image.asset(
                    "assets/images/profile_icon.png",
                    height: 85,
                    width: 85,
                  ),
                ),
                VerticalSpace(13),
                TextWidget(
                  "jacob_w",
                  fontColor: isDark ? AppColors.white : AppColors.black,
                ),
              ],
            ),
          ),
          CommonButton(
            backColor: const Color.fromRGBO(55, 151, 239, 1),
            text: "Log In",
            textColor: AppColors.white,
            width: double.maxFinite,
            height: 45,
            borderRadius: BorderRadius.circular(6),
            fontSize: 14,
            margin: const EdgeInsets.symmetric(
              horizontal: 34,
            ).copyWith(top: 12),
          ),
          GestureDetector(
            onTap: () => Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context) => const LoginScreenPage()),
            ),
            child: TextWidget(
              "Switch accounts",
              padding: const EdgeInsets.only(top: 10),
              fontColor: const Color.fromRGBO(55, 151, 239, 1),
              fontSize: 16,
            ),
          ),
          const Spacer(),
          CommonButton(
            width: double.maxFinite,
            height: 40,
            margin: const EdgeInsets.only(bottom: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextWidget(
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  "Dont have an account?",
                  fontColor: isDark
                      ? AppColors.white.withOpacity(0.5)
                      : const Color.fromRGBO(178, 178, 178, 24),
                  fontSize: 16,
                ),
                TextWidget(
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  " Sign up.",
                  fontColor: isDark
                      ? AppColors.white
                      : const Color.fromRGBO(38, 38, 38, 24),
                  fontSize: 16,
                ),
              ],
            ),
          ),
          Container(
            width: MediaQuery.of(context).size.width * 0.4,
            height: 5,
            clipBehavior: Clip.antiAlias,
            margin: const EdgeInsets.only(bottom: 9),
            decoration: BoxDecoration(
              color: isDark
                  ? AppColors.white
                  : const Color.fromRGBO(6, 6, 6, 1),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(width: 0, color: AppColors.transparent),
            ),
          ),
        ],
      ),
    );
  }
}
