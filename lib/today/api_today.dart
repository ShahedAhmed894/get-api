import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ApiToday extends StatefulWidget {
  const ApiToday({super.key});

  @override
  State<ApiToday> createState() => _ApiTodayState();
}

class _ApiTodayState extends State<ApiToday> {
  Map<String, dynamic>? user; // single user object
  bool loading = true;

  Future<void> dataFetch() async {
    const apiUrl = "https://raw.githubusercontent.com/ShahedAhmed894/api_today/refs/heads/main/today_api";
    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode == 200) {
      print("API success");
      final data = json.decode(response.body);
      setState(() {
        user = data["user"];
        loading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    dataFetch();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("API Call Example"),
      ),
      body: ListTile(
    title: Text(
    user!["name"] ,
      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
    ),
    subtitle: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    // Text("Email: ${user!["email"] ?? "N/A"}"),
      Text(user!["email"]),
    Text("Age: ${user!["age"]?.toString() ?? "N/A"}"),
    const SizedBox(height: 8),
    Text("City: ${user!["address"]["city"] ?? "N/A"}"),
    Text("Country: ${user!["address"]["country"] ?? "N/A"}"),
    ],
    ),
    ),
    );
  }
}
