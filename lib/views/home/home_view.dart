import 'package:flutter/material.dart';
import 'package:soccer/constant.dart';
import 'package:soccer/services/api_services.dart';
import 'package:soccer/views/widget/page_body.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    ApiServices data = ApiServices();
    return Scaffold(
      backgroundColor: kPrimaryColor,
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        elevation: 0.0,
        title: Text("Soccer", style: TextStyle(color: Colors.black)),
        centerTitle: true,
      ),
      body: FutureBuilder(
        future: ApiServices().getAllMatch(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return pageBody(snapshot.data!);
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}
