import 'package:flutter/material.dart';
import 'package:gender_app/components/gender_selector.dart';
import 'package:gender_app/components/height_slider.dart';
import 'package:gender_app/components/number_selector.dart';
import 'package:gender_app/core/app_colors.dart';
import 'package:gender_app/core/text_styles.dart';
import 'package:gender_app/screens/imc_result_screen.dart';

class ImcHomeScreen extends StatefulWidget {
  const ImcHomeScreen({super.key});

  @override
  State<ImcHomeScreen> createState() => _ImcHomeScreenState();
}

class _ImcHomeScreenState extends State<ImcHomeScreen> {
  double selectedHeight = 160;
  int age = 20;
  int weight = 80;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GenderSelector(),
        HeightSlider(
          selectedHeight: selectedHeight,
          onHeightChange: (newHeight) {
            setState(() {
              selectedHeight = newHeight;
            });
          },
        ),
        Row(
          children: [
            NumberSelector(
              tittle: 'PESO',
              value: weight,
              onIncrement: (value) {
                setState(() {
                  weight = value;
                });
              },
              onDecrement: (value) {
                setState(() {
                  weight = value;
                });
              },
            ),
            NumberSelector(
              tittle: 'EDAD',
              value: age,
              onIncrement: (value) {
                setState(() {
                  age = value;
                });
              },
              onDecrement: (value) {
                setState(() {
                  age = value;
                });
              },
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(top: 150, right: 16.0, left: 16.0),
          child: SizedBox(
            height: 60,
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder:
                        (context) => ImcResultScreen(
                          height: selectedHeight,
                          weight: weight,
                        ),
                  ),
                );
              },
              style: ButtonStyle(
                shape: WidgetStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                backgroundColor: WidgetStateProperty.all(AppColors.primary),
              ),
              child: Text("Calcular", style: TextStyles.bodyText),
            ),
          ),
        ),
      ],
    );
  }
}
