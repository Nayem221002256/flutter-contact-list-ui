import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/nayem_controller.dart';

class NayemView extends GetView<NayemController> {
  const NayemView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('NayemView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'NayemView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
