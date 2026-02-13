import 'package:flutter/material.dart';

Widget customText({required String t,required Color c}) =>    Text(
t,
style: TextStyle(
color: c,
fontSize: 30,
fontWeight: .bold,
),
);