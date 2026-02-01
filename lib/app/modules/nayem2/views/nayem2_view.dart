import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/nayem2_controller.dart';

class Nayem2View extends GetView<Nayem2Controller> {
  const Nayem2View({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nayem2View'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'Nayem2View is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
