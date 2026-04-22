import 'package:flutter/material.dart';
import 'package:lotteryapp/navigation/routes.dart';

class NumberAmountScreen extends StatelessWidget {
  const NumberAmountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Gerador de loteria")),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: SizedBox.expand(
          child: Column(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {
                        Navigator.pushNamed(context, Routes.result);
                      },
                      child: Text("Gerar Números"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
