import 'package:flutter/material.dart';

extension PaddingExtension on Widget {
  Widget setHorizontalPadding(BuildContext context, double value) {
    return Padding(
      padding: EdgeInsets.symmetric(
          horizontal: MediaQuery.of(context).size.width * value),
      child: this,
    );
  }

  Widget setVerticalPadding(BuildContext context, double value) {
    return Padding(
      padding: EdgeInsets.symmetric(
          vertical: MediaQuery.of(context).size.height * value),
      child: this,
    );
  }

  Widget setHorizontalAndVerticalPadding(
      BuildContext context, double horizontal, double vertical) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.width * horizontal,
        vertical: MediaQuery.of(context).size.height * vertical,
      ),
      child: this,
    );
  }
}
