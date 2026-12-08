import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:numbergeneratorapp/models/number_generator_model.dart';
import 'package:numbergeneratorapp/widgets/my_button_widget.dart';

class NumberGeneratorPage extends StatefulWidget {
  const new({super.key});



  @override
  State<NumberGeneratorPage> createState() => _NumberGeneratorPageState();
}

class _NumberGeneratorPageState extends State<NumberGeneratorPage> {
  final NumberGeneratorModel model = NumberGeneratorModel();
  final _gap = SizedBox(height : 8);
  String lastRound = "";

  Widget numberBox(bool isLeft) {
    return GestureDetector(
      onTap: model.isFinished
      ? null
      : (){
        setState(() {
          final a = model.first;
          final b = model.second;
          final before = model.correct;

          model.choose(isLeft);

          final isCorrect = model.correct > before;
          lastRound = "Last round : $a vs $b - ${isCorrect ? 'Correct' : 'Wrong'}";
        });
      },
    child: Container(
      width: 150,
      height: 150,
      alignment: Alignment.center,
      decoration:  BoxDecoration(border: Border.all(width: 2)),
      child: Text("?", style: TextStyle(fontSize: 36)),
    ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Number Generator"), centerTitle: true),
      body: Padding(
        padding: EdgeInsets.all(8),
        child:Column(
          children: [
            Text("Tap the bigger", style: TextStyle(fontSize: 18)),
            _gap,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [numberBox(true), numberBox(false)],
            ),
            _gap,
            Text("Round: ${model.count} / ${model.totalRounds}"),
            Text(lastRound),
            _gap,
            Text("Result", style: TextStyle(fontSize: 20)),
            Text("Correct : ${model.correct}"),
            Text("Incorrect : ${model.incorrect}"),
            _gap,
            if( model.isFinished)
            Text(
              model.message,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: model.correct > model.incorrect
                ? Colors.green
                :Colors.red,
              ),
            ),
            if (model.isFinished)
            Text(
              "Final score: ${model.correct} / ${model.totalRounds}",
              style: TextStyle(fontSize: 18),
            ),
            _gap,
            if (model.isFinished)
            MyButtonWidget(
              text: "PlayAgain",
              onPressed: () {
                setState(() {
                  model.reset();
                  lastRound = "";
                });
              },
            ),

          ],
        ),
      ),
    );
  }
}