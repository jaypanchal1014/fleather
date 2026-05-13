import 'package:flutter/material.dart';

class Controller {
  final TextEditingController textController = TextEditingController();

  final ValueNotifier<bool> isBold = ValueNotifier(false);

  final ValueNotifier<bool> isItalic = ValueNotifier(false);

  final ValueNotifier<bool> isUnderline = ValueNotifier(false);

  final ValueNotifier<bool> isHeading = ValueNotifier(false);

  final ValueNotifier<double> fontSize = ValueNotifier(18);

  final ValueNotifier<Color> textColor = ValueNotifier(Colors.black);

  final ValueNotifier<Color> backgroundColor = ValueNotifier(
    Colors.transparent,
  );

  bool isBulletList = false;

  bool isNumberedList = false;

  int currentNumber = 1;
}
