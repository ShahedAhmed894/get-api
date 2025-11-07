import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get_api/creator_model.dart';
import 'package:get_api/data_model.dart';
import 'package:http/http.dart';
class Model_api_output extends StatefulWidget {
  const Model_api_output({super.key});

  @override
  State<Model_api_output> createState() => _Model_api_outputState();
}

class _Model_api_outputState extends State<Model_api_output> {
  List<dynamic> users = [];
  bool loading = false;
  Future<void> data_fetch() async{
    final api_call = "https://raw.githubusercontent.com/ShahedAhmed894/model_json/refs/heads/main/model_api";
    final response = await get(Uri.parse(api_call));
    if(response.statusCode==200){
      
      var data=json.decode(response.body);
      setState(() {
        users=data["data"]["users"];
        loading = false;
      });
    }
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    data_fetch();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Text("model api"),
      ),
      body: ListView.builder(
        itemCount: users.length ,
         itemBuilder:(context, index) {
          // var _user=users[index];
          // var _profile=_user["profile"];
            return ListTile(
              title: Text(users[index]["profile"]["location"]),
              // title: Text(_profile['location']),
              // title: Text(users[index]["firstName"]),
              subtitle: Text(users[index]["email"]),
              trailing: Text(users[index]["age"].toString()),
            );
          },
      ),
    );
  }
}
