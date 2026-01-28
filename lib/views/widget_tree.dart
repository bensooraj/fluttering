import 'package:flutter/material.dart';
import 'package:her_app/data/constants.dart';
import 'package:her_app/data/notifiers.dart';
import 'package:her_app/views/pages/home_page.dart';
import 'package:her_app/views/pages/profile_page.dart';
import 'package:her_app/views/pages/settings_page.dart';
import 'package:her_app/views/widgets/navbar_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

String title = 'Her App';

List<Widget> pages = [HomePage(), ProfilePage()];

class WidgetTree extends StatelessWidget {
  const WidgetTree({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        centerTitle: true,
        // leading: Icon(Icons.woman),
        actions: [
          IconButton(
            onPressed: () async {
              isDarkModeNotifier.value = !isDarkModeNotifier.value;

              final SharedPreferences prefs =
                  await SharedPreferences.getInstance();

              await prefs.setBool(
                KConstants.isDarkModeKey,
                isDarkModeNotifier.value,
              );
            },
            icon: ValueListenableBuilder(
              valueListenable: isDarkModeNotifier,
              builder: (context, isDarkMode, child) {
                if (isDarkMode) {
                  return Icon(Icons.dark_mode);
                } else {
                  return Icon(Icons.light_mode);
                }
              },
            ),
          ),
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return SettingsPage(title: 'Setting');
                  },
                ),
              );
            },
            icon: Icon(Icons.settings),
          ),
        ],
        // backgroundColor: Colors.teal,
      ),
      body: ValueListenableBuilder(
        valueListenable: selectedPageIndexNotifier,
        builder: (context, selectedPageIndex, child) {
          return pages.elementAt(selectedPageIndex);
        },
      ),
      bottomNavigationBar: NavbarWidget(),
    );
  }
}
