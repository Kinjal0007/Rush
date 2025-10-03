import 'package:flutter/material.dart';

class AddYourStoreScreen extends StatelessWidget {
  const AddYourStoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Your Store')),
      body: const Center(child: Text('Add Your Store Screen')),
    );
  }
}

class HeloScreen extends StatelessWidget {
  const HeloScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Helo')),
      body: const Center(child: Text('Helo Screen')),
    );
  }
}

class HeloScreen1 extends StatelessWidget {
  const HeloScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Helo 1')),
      body: const Center(child: Text('Helo Screen 1')),
    );
  }
}
