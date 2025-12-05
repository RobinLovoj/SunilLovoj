import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class FabricDashboardPage extends HookWidget {
  const FabricDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    body: Container(
      child: Column(
        children: [
          Text('Fabric Dashboard'),
        ],
      ),
    ),  
    );
  }
}