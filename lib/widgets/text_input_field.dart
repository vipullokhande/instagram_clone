import 'package:flutter/material.dart';
import 'package:instagram_clone/common/widgets/app_colors.dart';
import 'package:instagram_clone/resources/dark_mode.dart';
import 'package:provider/provider.dart';

class TextInputField extends StatelessWidget {
  final TextEditingController textEditingController;
  final String hintText;
  final bool isPass;
  final TextInputType textInputType;
  const TextInputField({
    Key? key,
    required this.textEditingController,
    required this.hintText,
    this.isPass = false,
    required this.textInputType,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isDark = Provider.of<DarkMode>(context, listen: true).isDark;

    final inputBorder = OutlineInputBorder(
      borderSide: Divider.createBorderSide(context),
    );
    return TextField(
      autofocus: false,
      controller: textEditingController,
      obscureText: isPass,
      style: TextStyle(color: isDark ? AppColors.white : AppColors.black),
      keyboardType: textInputType,
      decoration: InputDecoration(
        border: inputBorder,
        hintText: hintText,
        hintStyle: TextStyle(
          color: isDark
              ? const Color.fromRGBO(185, 185, 185, 1)
              : const Color.fromARGB(255, 255, 255, 255),
        ),
        filled: true,
        fillColor: isDark
            ? const Color.fromRGBO(18, 18, 18, 1)
            : const Color.fromARGB(255, 86, 86, 86),
        focusedBorder: inputBorder,
        enabledBorder: inputBorder,
        contentPadding: const EdgeInsets.all(8.0),
      ),
    );
  }
}
