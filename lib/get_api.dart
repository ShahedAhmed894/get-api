import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
class Get_api extends StatefulWidget {
  const Get_api({super.key});

  @override
  State<Get_api> createState() => _Get_apiState();
}

class _Get_apiState extends State<Get_api> {
  List<dynamic> data = [];
  Future<void> data_fetch() async{
    final api = "https://raw.githubusercontent.com/ShahedAhmed894/project_j_son/refs/heads/main/api_json";
    final response = await get(Uri.parse(api));
    if(response.statusCode==200){
      setState(() {
        data=json.decode(response.body);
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
        backgroundColor: Colors.blueGrey,
        title: Text("Get api"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: List.generate(data.length, (index) {
            return Card(
              child: ListTile(
                title: Text(data[index]['title']),
                subtitle: Text(data[index]['body']),
                leading: Text(data[index]['userId'].toString()),
                trailing: Text(data[index]['id'].toString()),
              
              ),
            );
          },),
        ),
      )
    );
  }
}
