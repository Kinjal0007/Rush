import 'package:flutter/material.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wallet')),
      body: const Center(child: Text('Wallet Screen')),
    );
  }
}

class TransactionHistoryScreen extends StatelessWidget {
  const TransactionHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Transaction History')),
      body: const Center(child: Text('Transaction History Screen')),
    );
  }
}

class TopUpMethodScreen extends StatelessWidget {
  const TopUpMethodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Top Up Method')),
      body: const Center(child: Text('Top Up Method Screen')),
    );
  }
}

class TopUpScreen1 extends StatelessWidget {
  const TopUpScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Top Up 1')),
      body: const Center(child: Text('Top Up Screen 1')),
    );
  }
}

class TopUpScreen2 extends StatelessWidget {
  const TopUpScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Top Up 2')),
      body: const Center(child: Text('Top Up Screen 2')),
    );
  }
}

class SuccessfullyTopUpScreen extends StatelessWidget {
  const SuccessfullyTopUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Successfully Top Up')),
      body: const Center(child: Text('Successfully Top Up Screen')),
    );
  }
}
