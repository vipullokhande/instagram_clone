import 'package:flutter/material.dart';

class TextWidget extends StatelessWidget {
  String text;
  // String? fontFamily;
  double? fontSize;
  Color? fontColor;
  FontWeight? fontWeight;
  EdgeInsetsGeometry? padding;
  int maxLines;
  TextAlign? textAlign;
  double? letterSpacing;
  TextWidget(
    this.text, {
    super.key,
    this.padding = const EdgeInsets.all(0),
    // this.fontFamily = "Ubuntu",
    this.fontSize = 14,
    this.fontColor = Colors.black,
    this.fontWeight = FontWeight.normal,
    this.maxLines = 1,
    this.textAlign,
    this.letterSpacing = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? EdgeInsets.zero,
      child: Text(
        text,
        textAlign: textAlign ?? TextAlign.center,
        style: TextStyle(
          letterSpacing: letterSpacing,
          // fontFamily: fontFamily,
          fontSize: fontSize,
          color: fontColor,
          fontWeight: fontWeight,
          overflow: maxLines > 1 ? TextOverflow.ellipsis : TextOverflow.visible,
        ),
      ),
    );
  }
}
