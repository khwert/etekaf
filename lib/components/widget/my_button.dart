import 'package:flutter/material.dart';

Widget myButton(Function()? onTap, Widget child, Color backgroundColor,
    {double size = 45}) {
  return InkWell(
    borderRadius: const BorderRadius.all(Radius.circular(100)),
    onTap: onTap,
    child: Container(
        height: size,
        width: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: const BorderRadius.all(Radius.circular(100))),
        child: child),
  );
}
