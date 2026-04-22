import 'dart:math';

import 'package:flutter/material.dart';
import 'package:lotteryapp/components/lottery_ball.dart';

class ResultScreen extends StatelessWidget {
  ResultScreen({super.key, required this.amount})
    : numbers = (List.generate(
        60,
        (index) => index + 1,
      )..shuffle(Random())).take(amount).toList()..sort();

  final int amount;
  final List<int> numbers;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Números sorteados")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: GridView.builder(
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: numbers.length,
                itemBuilder: (context, index) {
                  final number = numbers[index];
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: LotteryBall(number: number),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
