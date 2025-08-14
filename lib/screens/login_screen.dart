// ignore_for_file: use_build_context_synchronously
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:instagram_clone/common/widgets/app_colors.dart';
import 'package:instagram_clone/common/widgets/text_widget.dart';
import 'package:instagram_clone/common/widgets/vertical_space.dart';
import 'package:instagram_clone/resources/auth_methods.dart';
import 'package:instagram_clone/resources/dark_mode.dart';
import 'package:instagram_clone/responsive/mobile_screen_layout.dart';
import 'package:instagram_clone/responsive/responsive_layout.dart';
import 'package:instagram_clone/responsive/web_screen_layout.dart';
import 'package:instagram_clone/screens/sign_up_screen.dart';
import 'package:instagram_clone/utils/utils.dart';
import 'package:instagram_clone/widgets/text_input_field.dart';
import 'package:provider/provider.dart';

class LoginScreenPage extends StatefulWidget {
  const LoginScreenPage({Key? key}) : super(key: key);

  @override
  State<LoginScreenPage> createState() => _LoginScreenPageState();
}

class _LoginScreenPageState extends State<LoginScreenPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;
  void loginuser() async {
    setState(() {
      _isLoading = true;
    });
    String res = await AuthMethods().loginUser(
      email: _emailController.text,
      password: _passwordController.text,
    );
    setState(() {
      _isLoading = false;
    });
    if (res != 'success') {
      showSnackBar(res, context);
    } else {
      Get.off(
        () => const ResponsiveLayout(
          webScreenLayout: WebScreenLayout(),
          mobileScreenLayout: MobileScreenLayout(),
        ),
      );
      showSnackBar("Logged in success", context);
    }
  }

  @override
  void dispose() {
    super.dispose();
    _emailController.dispose();
    _passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = Provider.of<DarkMode>(context, listen: true).isDark;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: isDark ? AppColors.black : AppColors.white,
      body: SafeArea(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.more_horiz,
                    color: isDark
                        ? AppColors.white
                        : const Color.fromRGBO(186, 186, 186, 1),
                  ),
                  const Spacer(),
                  PopupMenuButton(
                    position: PopupMenuPosition.under,
                    color: isDark ? AppColors.black : Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: isDark
                          ? const BorderSide(width: 1, color: AppColors.white)
                          : BorderSide.none,
                    ),
                    child: Row(
                      children: [
                        TextWidget(
                          "ENGLISH",
                          fontColor: isDark
                              ? AppColors.white
                              : const Color.fromRGBO(40, 79, 124, 1),
                          fontSize: 20,
                        ),
                        Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: isDark
                              ? AppColors.white
                              : const Color.fromRGBO(184, 184, 184, 1),
                        ),
                      ],
                    ),
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        child: TextWidget(
                          "ENGLISH",
                          fontColor: isDark
                              ? AppColors.white
                              : const Color.fromRGBO(40, 79, 124, 1),
                          fontSize: 20,
                        ),
                      ),
                      PopupMenuItem(
                        child: TextWidget(
                          "SPANISH",
                          fontColor: isDark
                              ? AppColors.white
                              : const Color.fromRGBO(40, 79, 124, 1),
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                ],
              ),
              Flexible(flex: 1, child: Container()),
              ShaderMask(
                shaderCallback: (col) => LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  // colors: [
                  //   Color.fromRGBO(144, 51, 186, 1),
                  //   Color.fromRGBO(202, 38, 133, 1),
                  //   Color.fromRGBO(232, 33, 79, 1),
                  // ],
                  colors: isDark
                      ? [AppColors.white, AppColors.white]
                      : [AppColors.black, AppColors.black],
                ).createShader(col),
                child: TextWidget(
                  "Instagram",
                  fontColor: Colors.white,
                  fontSize: 60,
                ),
              ),
              Flexible(flex: 1, child: Container()),
              VerticalSpace(20),
              TextInputField(
                textEditingController: _emailController,
                hintText: "Phone number,username, or email",
                textInputType: TextInputType.text,
              ),
              VerticalSpace(10),
              TextInputField(
                textEditingController: _passwordController,
                hintText: "Password",
                textInputType: TextInputType.visiblePassword,
                isPass: true,
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: TextWidget(
                    "Forgot password",
                    fontColor: const Color.fromRGBO(110, 179, 244, 1),
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              VerticalSpace(10),
              InkWell(
                onTap: () {
                  loginuser();
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 7),
                  alignment: Alignment.center,
                  decoration: const ShapeDecoration(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(7)),
                    ),
                    color: Color.fromRGBO(0, 153, 255, 1),
                  ),
                  child: _isLoading
                      ? const CircularProgressIndicator(
                          color: Colors.white,
                          backgroundColor: Colors.pink,
                        )
                      : TextWidget(
                          "Log In",
                          fontColor: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                ),
              ),
              VerticalSpace(18),
              TextWidget(
                "OR",
                fontColor: isDark
                    ? const Color.fromRGBO(153, 153, 153, 1)
                    : const Color.fromRGBO(164, 164, 164, 1),
                fontSize: 20,
              ),
              TextButton.icon(
                onPressed: () {},
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    vertical: 6,
                    horizontal: 20,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                icon: Container(
                  height: 22,
                  width: 22,
                  padding: const EdgeInsets.only(top: 4),
                  margin: const EdgeInsets.all(5).copyWith(left: 30),
                  color: const Color.fromRGBO(56, 151, 240, 1),
                  child: const Icon(
                    FontAwesomeIcons.facebookF,
                    size: 22,
                    color: Colors.white,
                  ),
                ),
                label: TextWidget(
                  padding: const EdgeInsets.only(right: 20),
                  "Log in with Facebook",
                  fontColor: const Color.fromRGBO(0, 153, 255, 1),
                  fontSize: 18,
                ),
              ),
              Flexible(flex: 3, child: Container()),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextWidget(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    "Dont have an account?",
                    fontColor: const Color.fromRGBO(217, 217, 217, 1),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const SignUpScreenPage(),
                        ),
                      );
                      _emailController.text = '';
                      _passwordController.text = '';
                    },
                    child: TextWidget(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      "  Sign Up",
                      fontWeight: FontWeight.bold,
                      fontColor: const Color.fromRGBO(0, 153, 255, 1),
                    ),
                  ),
                ],
              ),
              VerticalSpace(20),
            ],
          ),
        ),
      ),
    );
  }
}
