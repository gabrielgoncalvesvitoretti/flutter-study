import 'package:flutter/material.dart';
import 'package:flutter_sandbox/study/widgets/profile_seguidores.dart';
import 'package:flutter_sandbox/study/widgets/profile_text.dart';
import 'package:flutter_sandbox/study/widgets/profile_widget.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ProfileWidget(),
          ProfileText(),
          SizedBox(
            height: 20,
          ),
          ProfileSeguidores(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (value) {
          setState(() {
            _selectedIndex = value;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.shopping_cart_outlined),
            label: 'Cart',
          ),
          NavigationDestination(
            icon: Icon(Icons.star_outline),
            label: 'Favorites',
          ),
          NavigationDestination(
            icon: Icon(Icons.message_outlined),
            label: 'Message',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_3_outlined),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
