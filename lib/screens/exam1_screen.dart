import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Exam1Screen extends StatefulWidget {
  const Exam1Screen({super.key});

  @override
  State<Exam1Screen> createState() => _Exam1ScreenState();
}

class _Exam1ScreenState extends State<Exam1Screen> {
  var emp = [];
  Future<void> loadJson() async {
    var data = await rootBundle.loadString("assets/data.json");

    final result = json.decode(data);

    //print(result);
    setState(() {
      emp = result;
    });
  }

  @override
  void initState() {
    loadJson();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Exam1")),
      body: ListView.builder(
        itemCount: emp.length,
        itemBuilder: (context, index) {
          Map<String, dynamic> data = emp[index];
          return ListTile(
            title: Text("${data["first_name"]} ${data["last_name"]}"),
            subtitle: Text('${data['email']} ${data['gender']}'),
          );
        },
      ),
    );
  }
}
