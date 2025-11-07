import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

import '../data_model.dart';

class Model_api_output extends StatefulWidget {
  const Model_api_output({super.key});

  @override
  State<Model_api_output> createState() => _Model_api_outputState();
}

class _Model_api_outputState extends State<Model_api_output> {
  ApiResponse? apiResponse;
  bool loading = true;

  Future<void> data_fetch() async {
    final api_call = "https://raw.githubusercontent.com/ShahedAhmed894/model_json/refs/heads/main/model_api";
    final response = await get(Uri.parse(api_call));

    if (response.statusCode == 200) {
      setState(() {
        apiResponse = ApiResponse.fromJson(json.decode(response.body));
        loading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    data_fetch();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Text("Model API Output"),
      ),
      body: loading
          ? Container()
          : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // API Status Section

              // Users Section
              SizedBox(height: 10),
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: apiResponse?.data?.users?.length ?? 0,
                itemBuilder: (context, index) {
                  var user = apiResponse!.data!.users![index];
                  return Card(
                    child: ExpansionTile(

                      title: Text("${user.firstName} ${user.lastName}"),
                      subtitle: Text("@${user.username}"),
                      children: [
                        Padding(
                          padding: EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("ID: ${user.id}"),
                              Text("Email: ${user.email}"),
                              Text("Age: ${user.age}"),
                              Text("Role: ${user.role}"),
                              Text("Active: ${user.isActive}"),
                              Text("Created: ${user.createdAt}"),
                              Text("Updated: ${user.updatedAt}"),
                              SizedBox(height: 8),
                              Text("Profile:", style: TextStyle(fontWeight: FontWeight.bold)),
                              Text("  Bio: ${user.profile?.bio}"),
                              Text("  Location: ${user.profile?.location}"),
                              Text("  Phone: ${user.profile?.phoneNumber}"),
                              Text("  Avatar: ${user.profile?.avatar}"),
                              SizedBox(height: 8),
                              Text("Preferences:", style: TextStyle(fontWeight: FontWeight.bold)),
                              Text("  Theme: ${user.preferences?.theme}"),
                              Text("  Notifications: ${user.preferences?.notifications}"),
                              Text("  Language: ${user.preferences?.language}"),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),

            ],
          ),
    );
  }
}