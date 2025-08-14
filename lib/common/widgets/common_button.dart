import 'package:flutter/material.dart';
import 'package:instagram_clone/common/widgets/text_widget.dart';

class CommonButton extends StatelessWidget {
  double? width;
  double? height;
  Color? backColor;
  Color? textColor;
  double? fontSize;
  FontWeight? fontWeight;
  int? maxLines;
  TextAlign? textAlign;
  EdgeInsets? padding;
  EdgeInsets? margin;
  String? text;
  VoidCallback? onTap;
  BorderRadius? borderRadius;
  Border? border;
  List<BoxShadow>? boxShadow;
  Gradient? gradient;
  Widget? child;
  CommonButton({
    super.key,
    this.text,
    this.onTap,
    this.height,
    this.width,
    this.backColor,
    this.textColor,
    this.maxLines,
    this.textAlign,
    this.padding,
    this.margin,
    this.fontSize,
    this.fontWeight,
    this.borderRadius,
    this.border,
    this.boxShadow,
    this.gradient,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap,
      child: Container(
        margin: margin ?? EdgeInsets.zero,
        alignment: Alignment.center,
        height: height ?? 0,
        width: width ?? 0,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: backColor ?? Colors.white,
          borderRadius: borderRadius ?? BorderRadius.circular(0),
          border: border ??
              Border.all(
                width: 0,
                color: Colors.transparent,
              ),
          boxShadow: boxShadow ?? [],
          gradient: backColor != null
              ? gradient
              : const LinearGradient(
                  colors: [
                    Colors.transparent,
                    Colors.transparent,
                    Colors.transparent,
                  ],
                ),
        ),
        child: child ??
            TextWidget(
              text ?? '',
              textAlign: textAlign ?? TextAlign.start,
              padding: padding ?? const EdgeInsets.all(0),
              fontColor: textColor ?? Colors.black,
              fontSize: fontSize ?? 10,
              fontWeight: fontWeight ?? FontWeight.normal,
              maxLines: maxLines ?? 1,
            ),
      ),
    );
  }
}
