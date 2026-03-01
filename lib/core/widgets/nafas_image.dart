import 'package:flutter/material.dart';

class NafasImage extends StatelessWidget {
  const NafasImage({
    super.key,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
    this.alignment = Alignment.center,
  });

  final double? width;
  final double? height;
  final BoxFit fit;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: Image.asset(
        'assets/images/nafa.png',
        width: 200,
        height: 200,
        fit: fit,
      ),
    );
  }
}
