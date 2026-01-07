import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';
import 'calculator_button.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String showExp = '';
  String expression = '';
  String result = '';
  bool isScientific = false;

  @override
  Widget build(BuildContext context) {
    // Determine button size based on mode
    // Standard: 75
    // Scientific: Smaller to fit more columns.
    // Screen width is typically 360-400.
    // Standard: 4 cols * 75 + spacing ~ 300+
    // Scientific: 6 cols. 6 * 55 = 330.
    final double buttonSize = isScientific ? 55 : 75;
    final double buttonFontSize = isScientific ? 18 : 25;
    final double verticalSpacing = 15;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.white10,
        title: const Text(
          'Calculator',
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(isScientific ? Icons.calculate : Icons.science),
            tooltip: isScientific ? "Standard" : "Scientific",
            onPressed: () {
              setState(() {
                isScientific = !isScientific;
              });
            },
          ),
        ],
      ),
      body: Container(
        padding: const EdgeInsets.all(
          20,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              reverse: true,
              child: Text(
                showExp,
                maxLines: 1,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 40,
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Text(
              result,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 26,
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                if (isScientific) ...[
                  // Scientific Column 1
                  Column(
                    children: [
                      CalculatorButton(
                        text: "sin",
                        backgroundColor: Colors.grey[900]!,
                        textColor: Colors.white,
                        onPressed: () => clicked('sin('),
                        width: buttonSize,
                        height: buttonSize,
                        fontSize: buttonFontSize,
                      ),
                      SizedBox(height: verticalSpacing),
                      CalculatorButton(
                        text: "cos",
                        backgroundColor: Colors.grey[900]!,
                        textColor: Colors.white,
                        onPressed: () => clicked('cos('),
                        width: buttonSize,
                        height: buttonSize,
                        fontSize: buttonFontSize,
                      ),
                      SizedBox(height: verticalSpacing),
                      CalculatorButton(
                        text: "tan",
                        backgroundColor: Colors.grey[900]!,
                        textColor: Colors.white,
                        onPressed: () => clicked('tan('),
                        width: buttonSize,
                        height: buttonSize,
                        fontSize: buttonFontSize,
                      ),
                      SizedBox(height: verticalSpacing),
                      CalculatorButton(
                        text: "π",
                        backgroundColor: Colors.grey[900]!,
                        textColor: Colors.white,
                        onPressed: () => clicked('pi'),
                        width: buttonSize,
                        height: buttonSize,
                        fontSize: buttonFontSize,
                      ),
                      SizedBox(height: verticalSpacing),
                      CalculatorButton(
                        text: "e",
                        backgroundColor: Colors.grey[900]!,
                        textColor: Colors.white,
                        onPressed: () => clicked('e'),
                        width: buttonSize,
                        height: buttonSize,
                        fontSize: buttonFontSize,
                      ),
                    ],
                  ),
                  // Scientific Column 2
                  Column(
                    children: [
                      CalculatorButton(
                        text: "ln",
                        backgroundColor: Colors.grey[900]!,
                        textColor: Colors.white,
                        onPressed: () => clicked('ln('),
                        width: buttonSize,
                        height: buttonSize,
                        fontSize: buttonFontSize,
                      ),
                      SizedBox(height: verticalSpacing),
                      CalculatorButton(
                        text: "log",
                        backgroundColor: Colors.grey[900]!,
                        textColor: Colors.white,
                        onPressed: () => clicked('log('),
                        width: buttonSize,
                        height: buttonSize,
                        fontSize: buttonFontSize,
                      ),
                      SizedBox(height: verticalSpacing),
                      CalculatorButton(
                        text: "√",
                        backgroundColor: Colors.grey[900]!,
                        textColor: Colors.white,
                        onPressed: () => clicked('sqrt('),
                        width: buttonSize,
                        height: buttonSize,
                        fontSize: buttonFontSize,
                      ),
                      SizedBox(height: verticalSpacing),
                      CalculatorButton(
                        text: "^",
                        backgroundColor: Colors.grey[900]!,
                        textColor: Colors.white,
                        onPressed: () => clicked('^'),
                        width: buttonSize,
                        height: buttonSize,
                        fontSize: buttonFontSize,
                      ),
                      SizedBox(height: verticalSpacing),
                      CalculatorButton(
                        text: "(",
                        backgroundColor: Colors.grey[900]!,
                        textColor: Colors.white,
                        onPressed: () => clicked('('),
                        width: buttonSize,
                        height: buttonSize,
                        fontSize: buttonFontSize,
                      ),
                    ],
                  ),
                  // Close parenthesis / factorial column (can put ) in col 2 or new col.
                  // Wait, col 2 has 5 items.
                  // I need ')' somewhere.
                  // Let's replace 'e' with ')' in Col 2 or put it elsewhere.
                  // I'll add ')' in Col 2 at bottom? No Col 2 has 5 items.
                  // Current standard cols also have 5 rows.
                  // Let's squeeze ')' next to '('?
                  // No, let's look at Col 2 again: ln, log, sqrt, ^, (
                  // Maybe replace ^ with )? No ^ is important.
                  // Maybe put ( and ) in one button? No.
                  // Let's replace 'pi' with ')'? No.
                  // I'll swap 'e' for ')'. 'e' is less used than ')'.
                ],
                // Standard Column 1
                Column(
                  children: [
                    CalculatorButton(
                      text: "AC",
                      backgroundColor: Colors.grey[900]!,
                      textColor: Colors.white,
                      onPressed: () {
                        if (mounted) {
                          setState(() {
                            expression = '';
                            showExp = '';
                            result = '';
                          });
                        }
                      },
                      width: buttonSize,
                      height: buttonSize,
                      fontSize: buttonFontSize,
                    ),
                    SizedBox(height: verticalSpacing),
                    CalculatorButton(
                      text: "7",
                      backgroundColor: Colors.grey[850]!,
                      textColor: Colors.white,
                      onPressed: () => clicked('7'),
                      width: buttonSize,
                      height: buttonSize,
                      fontSize: buttonFontSize,
                    ),
                    SizedBox(height: verticalSpacing),
                    CalculatorButton(
                      text: "4",
                      backgroundColor: Colors.grey[850]!,
                      textColor: Colors.white,
                      onPressed: () => clicked('4'),
                      width: buttonSize,
                      height: buttonSize,
                      fontSize: buttonFontSize,
                    ),
                    SizedBox(height: verticalSpacing),
                    CalculatorButton(
                      text: "1",
                      backgroundColor: Colors.grey[850]!,
                      textColor: Colors.white,
                      onPressed: () => clicked('1'),
                      width: buttonSize,
                      height: buttonSize,
                      fontSize: buttonFontSize,
                    ),
                    SizedBox(height: verticalSpacing),
                    CalculatorButton(
                      text: "00",
                      backgroundColor: Colors.grey[850]!,
                      textColor: Colors.white,
                      onPressed: () => clicked('00'),
                      width: buttonSize,
                      height: buttonSize,
                      fontSize: buttonFontSize,
                    ),
                  ],
                ),
                // Standard Column 2
                Column(
                  children: [
                    CalculatorButton(
                      text: "",
                      icon: isScientific ? Icons.arrow_back : Icons.backspace_outlined, // Backspace icon
                      backgroundColor: Colors.grey[900]!,
                      textColor: Colors.white,
                      onPressed: () {
                        if (mounted) {
                          setState(() {
                            if (expression.isNotEmpty) {
                              expression = expression.substring(0, expression.length - 1);
                              showExp = showExp.substring(0, showExp.length - 1);
                              if (expression.contains(RegExp(r'[+/*%-]'))) {
                                clickEvaluation();
                              }
                            }
                          });
                        }
                      },
                      width: buttonSize,
                      height: buttonSize,
                      fontSize: buttonFontSize,
                    ),
                    SizedBox(height: verticalSpacing),
                    CalculatorButton(
                      text: "8",
                      backgroundColor: Colors.grey[850]!,
                      textColor: Colors.white,
                      onPressed: () => clicked('8'),
                      width: buttonSize,
                      height: buttonSize,
                      fontSize: buttonFontSize,
                    ),
                    SizedBox(height: verticalSpacing),
                    CalculatorButton(
                      text: "5",
                      backgroundColor: Colors.grey[850]!,
                      textColor: Colors.white,
                      onPressed: () => clicked('5'),
                      width: buttonSize,
                      height: buttonSize,
                      fontSize: buttonFontSize,
                    ),
                    SizedBox(height: verticalSpacing),
                    CalculatorButton(
                      text: "2",
                      backgroundColor: Colors.grey[850]!,
                      textColor: Colors.white,
                      onPressed: () => clicked('2'),
                      width: buttonSize,
                      height: buttonSize,
                      fontSize: buttonFontSize,
                    ),
                    SizedBox(height: verticalSpacing),
                    CalculatorButton(
                      text: "0",
                      backgroundColor: Colors.grey[850]!,
                      textColor: Colors.white,
                      onPressed: () => clicked('0'),
                      width: buttonSize,
                      height: buttonSize,
                      fontSize: buttonFontSize,
                    ),
                  ],
                ),
                // Standard Column 3
                Column(
                  children: [
                    CalculatorButton(
                      text: "/",
                      icon: CupertinoIcons.divide,
                      backgroundColor: Colors.grey[900]!,
                      textColor: Colors.white,
                      onPressed: () => clicked('/'),
                      width: buttonSize,
                      height: buttonSize,
                      fontSize: buttonFontSize,
                    ),
                    SizedBox(height: verticalSpacing),
                    CalculatorButton(
                      text: "9",
                      backgroundColor: Colors.grey[850]!,
                      textColor: Colors.white,
                      onPressed: () => clicked('9'),
                      width: buttonSize,
                      height: buttonSize,
                      fontSize: buttonFontSize,
                    ),
                    SizedBox(height: verticalSpacing),
                    CalculatorButton(
                      text: "6",
                      backgroundColor: Colors.grey[850]!,
                      textColor: Colors.white,
                      onPressed: () => clicked('6'),
                      width: buttonSize,
                      height: buttonSize,
                      fontSize: buttonFontSize,
                    ),
                    SizedBox(height: verticalSpacing),
                    CalculatorButton(
                      text: "3",
                      backgroundColor: Colors.grey[850]!,
                      textColor: Colors.white,
                      onPressed: () => clicked('3'),
                      width: buttonSize,
                      height: buttonSize,
                      fontSize: buttonFontSize,
                    ),
                    SizedBox(height: verticalSpacing),
                    CalculatorButton(
                      text: ".",
                      backgroundColor: Colors.grey[850]!,
                      textColor: Colors.white,
                      onPressed: () => clicked('.'),
                      width: buttonSize,
                      height: buttonSize,
                      fontSize: buttonFontSize,
                    ),
                  ],
                ),
                // Standard Column 4
                Column(
                  children: [
                    CalculatorButton(
                      text: "X",
                      backgroundColor: Colors.grey[900]!,
                      textColor: Colors.white,
                      onPressed: () => clicked('x'),
                      width: buttonSize,
                      height: buttonSize,
                      fontSize: buttonFontSize,
                    ),
                    SizedBox(height: verticalSpacing),
                    CalculatorButton(
                      text: "-",
                      backgroundColor: Colors.grey[850]!,
                      textColor: Colors.white,
                      onPressed: () => clicked('-'),
                      width: buttonSize,
                      height: buttonSize,
                      fontSize: buttonFontSize,
                    ),
                    SizedBox(height: verticalSpacing),
                    CalculatorButton(
                      text: "+",
                      backgroundColor: Colors.grey[850]!,
                      textColor: Colors.white,
                      onPressed: () => clicked('+'),
                      width: buttonSize,
                      height: buttonSize,
                      fontSize: buttonFontSize,
                    ),
                    SizedBox(height: verticalSpacing),
                    if (isScientific) ...[
                      // In scientific mode, split = into two buttons to fit ')'?
                      // Or just keep '=' large.
                      // If I need ')' I can put it above '='?
                      // The previous col ended with '.'.
                      // Let's put ')' in the 4th column?
                      // No, let's just make '=' smaller and add ')' below it?
                      // Original '=' was 165 height (2*75 + 15).
                      // If I make '=' single height, I gain a slot.
                      // I can put ')' there.
                      CalculatorButton(
                        text: ")",
                        backgroundColor: Colors.grey[850]!,
                        textColor: Colors.white,
                        onPressed: () => clicked(')'),
                        width: buttonSize,
                        height: buttonSize,
                        fontSize: buttonFontSize,
                      ),
                      SizedBox(height: verticalSpacing),
                      CalculatorButton(
                        text: "=",
                        backgroundColor: Colors.indigo,
                        textColor: Colors.white,
                        onPressed: () => clicked('='),
                        width: buttonSize,
                        height: buttonSize, // Single height in scientific
                        fontSize: buttonFontSize,
                      ),
                    ] else ...[
                      CalculatorButton(
                        text: "=",
                        backgroundColor: Colors.indigo,
                        textColor: Colors.white,
                        onPressed: () => clicked('='),
                        width: buttonSize,
                        height: buttonSize * 2 + verticalSpacing, // Double height
                        fontSize: buttonFontSize,
                      ),
                    ]
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void clicked(String button) {
    if (showExp == "Expression Error") {
      showExp = '';
      expression = '';
      result = '';
    }
    if (button == '=') {
      if (expression.isNotEmpty) {
        evaluateExpression();
      }
    } else {
      if (button == 'x' || button == '+' || button == '/' || button == '-' || button == '^') {
        if (expression.isNotEmpty) {
          // Check if last char is an operator
           if (expression.endsWith('*') || expression.endsWith('+') || expression.endsWith('/') || expression.endsWith('-') || expression.endsWith('^')) {
             // Replace operator
             if (button == 'x') {
               expression = '${expression.substring(0, expression.length - 1)}*';
               showExp = '${showExp.substring(0, showExp.length - 1)}x';
             } else {
               expression = expression.substring(0, expression.length - 1) + button;
               showExp = showExp.substring(0, showExp.length - 1) + button;
             }
           } else {
             // Append operator
             if (button == 'x') {
               expression = '$expression*';
             } else {
               expression = expression + button;
             }
             showExp = showExp + button;
           }
        }
      } else if (button == 'sin(' || button == 'cos(' || button == 'tan(' || button == 'log(' || button == 'ln(' || button == 'sqrt(') {
         // Append function
         expression = expression + button;
         showExp = showExp + button; // Or simplified name?
      } else if (button == 'pi') {
         expression = expression + '3.14159265';
         showExp = showExp + 'π';
      } else if (button == 'e') {
         expression = expression + '2.71828182';
         showExp = showExp + 'e';
      } else {
        // Numbers, brackets, etc.
        expression = expression + button;
        showExp = showExp + button;
      }

      // Try to evaluate if possible
      if (expression.contains(RegExp(r'[+/*%\-^]')) || expression.contains('(')) {
        // Only evaluate if parentheses are balanced?
        // Parser might throw error if not balanced, caught by try-catch
        clickEvaluation();
      }
    }
  }

  void evaluateExpression() {
    try {
      Parser p = Parser();
      Expression exp = p.parse(expression);
      ContextModel cm = ContextModel();
      double value = exp.evaluate(EvaluationType.REAL, cm);
      setState(
        () {
          if (value % 1 == 0) {
            showExp = value.toInt().toString();
          } else {
            showExp = value.toString();
          }
          expression = showExp;
          result = '';
        },
      );
    } catch (e) {
      showExp = "Expression Error";
    }
  }

  void clickEvaluation() {
    try {
      Parser p = Parser();
      Expression exp = p.parse(expression);
      ContextModel cm = ContextModel();
      double value = exp.evaluate(EvaluationType.REAL, cm);
      setState(
        () {
          if (value % 1 == 0) {
            result = value.toInt().toString();
          } else {
            result = value.toString();
          }
        },
      );
    } catch (e) {
      result = "";
    }
  }
}
