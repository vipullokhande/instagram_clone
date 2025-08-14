import 'package:flutter/material.dart';

class VerticalSpace extends StatelessWidget {
  double height;
  Widget? optionalWidget;
  VerticalSpace(
    this.height, {
    super.key,
    this.optionalWidget,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: optionalWidget ?? const SizedBox(),
    );
  }
}
