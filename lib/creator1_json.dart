import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
class creator_json extends StatefulWidget {
  const creator_json({super.key});

  @override
  State<creator_json> createState() => _creator_jsonState();
}

class _creator_jsonState extends State<creator_json> {
  List<dynamic> data = [];
  Future<void> fetch_data() async{
    final get_api = "https://raw.githubusercontent.com/ShahedAhmed894/creator_json/refs/heads/main/creator1_json";
    final response = await get(Uri.parse(get_api));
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
    fetch_data();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: Text("creator json"),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: 
            List.generate(data.length, (index){
              return Card(
                child:ListTile(
                  title: Text(data[index]['name']),
                  subtitle: Text(data[index]['description']),
                  leading:Text(data[index]['userId'].toString()) ,
                  trailing: Image.network(data[index]['image']),
                ),
              );
            })

          
        ),
      ),
    );
  }
}
