import 'package:flutter/material.dart';
import 'package:soccer/model/model.dart';
import 'package:soccer/views/widget/goal_state.dart';
import 'package:soccer/views/widget/match_tile.dart';
import 'package:soccer/views/widget/team_state.dart';

Widget pageBody(List<SoccerMatch> allMatches) {
  return Column(
    children: [
      Expanded(
        flex: 2,
        child: Container(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                teamState(
                  "Local Team",
                  (allMatches[0].home!.logo).toString(),
                  (allMatches[0].home!.name).toString(),
                ),
                goalState(
                  (allMatches[0].fixture!.status!.elapsed)!.toInt(),
                  (allMatches[0].goals!.home)!.toInt(),
                  (allMatches[0].goals!.away)!.toInt(),
                ),
                teamState(
                  "Visitor Team",
                  (allMatches[0].away!.logo).toString(),
                  (allMatches[0].away!.name).toString(),
                ),
              ],
            ),
          ),
        ),
      ),

      Expanded(
        flex: 5,
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.deepPurple,
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(40),
              topLeft: Radius.circular(40),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "MATCHES",
                  style: TextStyle(fontSize: 24, color: Colors.white),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: allMatches.length,
                    itemBuilder: (context, index) {
                      return matchTile(allMatches[index]);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ],
  );
}
