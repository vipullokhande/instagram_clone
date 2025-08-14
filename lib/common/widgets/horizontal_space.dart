import 'package:flutter/material.dart';

class HorizontalSpace extends StatelessWidget {
  double width;
  Widget? optionalWidget;
  HorizontalSpace(
    this.width, {
    super.key,
    this.optionalWidget,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: optionalWidget ?? const SizedBox(),
    );
  }
}
