import 'dart:math';

class NumberGeneratorModel {
  final Random _random = Random ();

  int first = 0;
  int second = 0;
  int correct = 0;
  int incorrect = 0;
  int count = 0;
  final int totalRounds = 10;

  NumberGeneratorModel(){
    newNumbers();
  }

  bool get isFinished => count >= totalRounds;
 //two different number frm 1 to 100
  void newNumbers(){
    do {
      first =_random.nextInt(100) +1;
      second =_random.nextInt(100) +1;

    } while (first == second);
  }
//leftchosen = true when the user taps the left box
  void choose(bool leftChosen){
    if (isFinished ) return;

    final bool leftIsBigger = first > second;

    if(leftChosen == leftIsBigger){
      correct++;
    }else{
      incorrect++;
    }
    count++;

    if (!isFinished) newNumbers();
  }

  void reset(){
    correct = 0;
    incorrect=0;
    count = 0;
    newNumbers();

  }

  String get message {
    if (!isFinished) return "";
    return correct > incorrect? "You Won" : "Ypu Lose";
  }


}