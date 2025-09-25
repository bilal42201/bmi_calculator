import 'package:flutter/cupertino.dart';

import '../constants.dart';

class BottomButton extends StatelessWidget {
  BottomButton({required this.onTap, required this.buttonTitle});
  final void Function() onTap;
  late final String buttonTitle;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: kBottomColorHeight,
        width: double.infinity,
        color: kBottomContainerColor,
        margin: const EdgeInsets.only(top: 5.0),
        padding: const EdgeInsets.only(bottom: 20.0),
        child: Center(child: Text(buttonTitle, style: kLargeButtonTextStyle)),
      ),
    );
  }
}