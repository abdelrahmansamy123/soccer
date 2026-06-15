import 'package:flutter/material.dart';

Widget teamState(String team, String urLogo, String teamName) {
  return Expanded(
    child: Column(
      children: [
        Text(team, style: TextStyle(fontSize: 20)),
        SizedBox(height: 10),
        Expanded(child: Image.network(urLogo, width: 54)),
        SizedBox(height: 10),
        Expanded(child: Text(teamName, style: TextStyle(fontSize: 18))),
      ],
    ),
  );
}
