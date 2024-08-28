import 'package:flutter/material.dart';
import 'glass.dart';

class Loading extends StatelessWidget {
  // ignore: use_super_parameters
  const Loading({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const GlassMorphism(
      start: 0.9,
      end: 0.6,
      child: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
