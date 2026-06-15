import 'package:flutter/material.dart';

Widget goalState(int expendedTime, int homeGoal, int awayGoal) {
  var elapsed = expendedTime;
  var home = homeGoal;
  var away = awayGoal;
  if (home == null) home = 0;
  if (away == null) away = 0;
  if (elapsed == null) elapsed = 0;

  return Expanded(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('${expendedTime}', style: TextStyle(fontSize: 30)),
        Expanded(
          child: Center(
            child: Text(
              '${homeGoal} - ${awayGoal}',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 36),
            ),
          ),
        ),
      ],
    ),
  );
}
