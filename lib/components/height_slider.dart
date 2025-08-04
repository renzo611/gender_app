import 'package:flutter/material.dart';
import 'package:gender_app/core/app_colors.dart';
import 'package:gender_app/core/text_styles.dart';

class HeightSlider extends StatefulWidget {
  final double selectedHeight;
  final Function(double) onHeightChange;
  const HeightSlider({
    super.key,
    required this.selectedHeight,
    required this.onHeightChange,
  });

  @override
  State<HeightSlider> createState() => _HeightSliderState();
}

class _HeightSliderState extends State<HeightSlider> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, top: 40),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: AppColors.backgroundComponent,
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Text("ALTURA", style: TextStyles.bodyText),
            ),
            Text(
              '${widget.selectedHeight.toStringAsFixed(0)} cm',
              style: TextStyle(
                color: Colors.white,
                fontSize: 38,
                fontWeight: FontWeight.bold,
              ),
            ),
            Slider(
              min: 150,
              max: 220,
              divisions: 70,
              value: widget.selectedHeight,
              onChanged: (double newHeight) {
                setState(() {
                  widget.onHeightChange(newHeight);
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
