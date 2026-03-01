import 'package:flutter/material.dart';
import 'package:news_app/modules/home/view_model/theme_view_model.dart';
import 'package:provider/provider.dart';

class HomeDrawer extends StatelessWidget {
  final VoidCallback onHomeClicked;

  const HomeDrawer({super.key, required this.onHomeClicked});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    var themeProvider = Provider.of<ThemeViewModel>(context);

    return Drawer(
      backgroundColor: const Color(0xFF171717),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            height: size.height * 0.2,
            color: Colors.white,
            alignment: Alignment.center,
            child: const Text(
              "News App",
              style: TextStyle(
                color: Colors.black,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 20),
          _buildDrawerItem(
            context,
            icon: Icons.home_outlined,
            title: "Go To Home",
            onTap: onHomeClicked,
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Divider(color: Colors.white, thickness: 0.5),
          ),
          _buildSettingsSection(
            context,
            icon: Icons.brush_outlined,
            title: "Them",
            selectedValue: themeProvider.themeMode == ThemeMode.dark ? "Dark" : "Light",
            options: ["Dark", "Light"],
            onChanged: (value) {
              themeProvider.changeTheme(value);
            },
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Divider(color: Colors.white, thickness: 0.5),
          ),
          _buildSettingsSection(
            context,
            icon: Icons.language_outlined,
            title: "Language",
            selectedValue: "English",
            options: ["English", "Arabic"],
            onChanged: (value) {},
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(BuildContext context,
      {required IconData icon, required String title, required VoidCallback onTap}) {
    return ListTile(
      leading: Icon(icon, color: Colors.white, size: 28),
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      onTap: onTap,
    );
  }

  Widget _buildSettingsSection(BuildContext context,
      {required IconData icon,
      required String title,
      required String selectedValue,
      required List<String> options,
      required ValueChanged<String?> onChanged}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.white, size: 28),
              const SizedBox(width: 15),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white),
              borderRadius: BorderRadius.circular(15),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: selectedValue,
                dropdownColor: const Color(0xFF171717),
                icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
                isExpanded: true,
                style: const TextStyle(color: Colors.white, fontSize: 16),
                items: options.map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: onChanged,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
