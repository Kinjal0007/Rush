import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: const Center(child: Text('Profile Screen')),
    );
  }
}

class ProfileEditScreen1 extends StatelessWidget {
  const ProfileEditScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile Edit 1')),
      body: const Center(child: Text('Profile Edit Screen 1')),
    );
  }
}

class ProfileEditScreen2 extends StatelessWidget {
  const ProfileEditScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile Edit 2')),
      body: const Center(child: Text('Profile Edit Screen 2')),
    );
  }
}
