import 'package:flutter/material.dart';
import 'package:her_app/data/constants.dart';
import 'package:her_app/views/pages/onboarding_page.dart';
import 'package:her_app/views/widgets/container_widget.dart';
import 'package:her_app/views/widgets/hero_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              HeroWidget(title: 'Course Page', nextPage: OnboardingPage()),
              Column(
                children: List.generate(3, (index) {
                  return ContainerWidget(
                    title: '[0$index] Basic Card Layout',
                    description: '[$index] Basic Card Layout Description',
                  );
                }),
              ),
              ...List.generate(3, (index) {
                return ContainerWidget(
                  title: '[1$index] ${KCardList.cardList[index]}',
                  description:
                      '[$index] ${KCardList.cardList[index]} Description',
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
