import 'dart:convert' as convert;

import 'package:flutter/material.dart';
import 'package:her_app/data/class/activity_class.dart';
import 'package:her_app/views/pages/onboarding_page.dart';
import 'package:her_app/views/widgets/hero_widget.dart';
import 'package:http/http.dart' as http;

class CoursePage extends StatefulWidget {
  const CoursePage({super.key});

  @override
  State<CoursePage> createState() => _CoursePageState();
}

class _CoursePageState extends State<CoursePage> {
  @override
  void initState() {
    getData();
    super.initState();
  }

  Future<Activity> getData() async {
    var url = Uri.https('bored-api.appbrewery.com', '/random', {
      // 'q': '{http}',
    });
    var response = await http.get(url);
    if (response.statusCode == 200) {
      return Activity.fromJson(
        convert.jsonDecode(response.body) as Map<String, dynamic>,
      );
    } else {
      print('Request failed with status: ${response.statusCode}.');
      throw Exception('Failed to load activity');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: FutureBuilder(
        future: getData(),
        builder: (context, AsyncSnapshot<Activity> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return CircularProgressIndicator();
          }
          if (snapshot.hasData) {
            Activity activity = snapshot.data!;
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    HeroWidget(title: 'Course', nextPage: OnboardingPage()),
                    Text(activity.activity ?? 'No Activity'),
                  ],
                ),
              ),
            );
          } else {
            return Center(child: Text('Error loading activity data'));
          }
        },
      ),
    );
  }
}
