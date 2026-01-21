import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String showExp = '';
  String expression = '';
  String result = '';
  bool isResultDisplayed = false;

  @override
  Widget build(BuildContext context) {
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
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        Container(
                          width: 75,
                          height: 75,
                          decoration: BoxDecoration(
                            color: Colors.grey[900],
                            borderRadius: BorderRadius.circular(
                              75,
                            ),
                          ),
                          child: TextButton(
                            onPressed: () {
                              if (mounted) {
                                setState(
                                  () {
                                    expression = '';
                                    showExp = '';
                                    result = '';
                                    isResultDisplayed = false;
                                  },
                                );
                              }
                            },
                            child: const Text(
                              "AC",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        Container(
                          width: 75,
                          height: 75,
                          decoration: BoxDecoration(
                            color: Colors.grey[850],
                            borderRadius: BorderRadius.circular(
                              75,
                            ),
                          ),
                          child: TextButton(
                            onPressed: () {
                              if (mounted) {
                                setState(
                                  () {
                                    clicked('7');
                                  },
                                );
                              }
                            },
                            child: const Text(
                              "7",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        Container(
                          width: 75,
                          height: 75,
                          decoration: BoxDecoration(
                            color: Colors.grey[850],
                            borderRadius: BorderRadius.circular(
                              75,
                            ),
                          ),
                          child: TextButton(
                            onPressed: () {
                              if (mounted) {
                                setState(
                                  () {
                                    clicked('4');
                                  },
                                );
                              }
                            },
                            child: const Text(
                              "4",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        Container(
                          width: 75,
                          height: 75,
                          decoration: BoxDecoration(
                            color: Colors.grey[850],
                            borderRadius: BorderRadius.circular(
                              75,
                            ),
                          ),
                          child: TextButton(
                            onPressed: () {
                              if (mounted) {
                                setState(
                                  () {
                                    clicked('1');
                                  },
                                );
                              }
                            },
                            child: const Text(
                              "1",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        Container(
                          width: 75,
                          height: 75,
                          decoration: BoxDecoration(
                            color: Colors.grey[850],
                            borderRadius: BorderRadius.circular(
                              75,
                            ),
                          ),
                          child: TextButton(
                            onPressed: () {
                              if (mounted) {
                                setState(
                                  () {
                                    clicked('00');
                                  },
                                );
                              }
                            },
                            child: const Text(
                              "00",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Container(
                          width: 75,
                          height: 75,
                          decoration: BoxDecoration(
                            color: Colors.grey[900],
                            borderRadius: BorderRadius.circular(
                              75,
                            ),
                          ),
                          child: IconButton(
                            onPressed: () {
                              if (mounted) {
                                setState(
                                  () {
                                    backspace();
                                  },
                                );
                              }
                            },
                            icon: const Icon(
                              Icons.backspace_outlined,
                              color: Colors.white,
                              size: 25,
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        Container(
                          width: 75,
                          height: 75,
                          decoration: BoxDecoration(
                            color: Colors.grey[850],
                            borderRadius: BorderRadius.circular(
                              75,
                            ),
                          ),
                          child: TextButton(
                            onPressed: () {
                              if (mounted) {
                                setState(
                                  () {
                                    clicked('8');
                                  },
                                );
                              }
                            },
                            child: const Text(
                              "8",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        Container(
                          width: 75,
                          height: 75,
                          decoration: BoxDecoration(
                            color: Colors.grey[850],
                            borderRadius: BorderRadius.circular(
                              75,
                            ),
                          ),
                          child: TextButton(
                            onPressed: () {
                              if (mounted) {
                                setState(
                                  () {
                                    clicked('5');
                                  },
                                );
                              }
                            },
                            child: const Text(
                              "5",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        Container(
                          width: 75,
                          height: 75,
                          decoration: BoxDecoration(
                            color: Colors.grey[850],
                            borderRadius: BorderRadius.circular(
                              75,
                            ),
                          ),
                          child: TextButton(
                            onPressed: () {
                              if (mounted) {
                                setState(
                                  () {
                                    clicked('2');
                                  },
                                );
                              }
                            },
                            child: const Text(
                              "2",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        Container(
                          width: 75,
                          height: 75,
                          decoration: BoxDecoration(
                            color: Colors.grey[850],
                            borderRadius: BorderRadius.circular(
                              75,
                            ),
                          ),
                          child: TextButton(
                            onPressed: () {
                              if (mounted) {
                                setState(
                                  () {
                                    clicked('0');
                                  },
                                );
                              }
                            },
                            child: const Text(
                              "0",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Container(
                          width: 75,
                          height: 75,
                          decoration: BoxDecoration(
                            color: Colors.grey[900],
                            borderRadius: BorderRadius.circular(
                              75,
                            ),
                          ),
                          child: IconButton(
                            onPressed: () {
                              if (mounted) {
                                setState(
                                  () {
                                    clicked('/');
                                  },
                                );
                              }
                            },
                            icon: const Icon(
                              CupertinoIcons.divide,
                              color: Colors.white,
                              size: 25,
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        Container(
                          width: 75,
                          height: 75,
                          decoration: BoxDecoration(
                            color: Colors.grey[850],
                            borderRadius: BorderRadius.circular(
                              75,
                            ),
                          ),
                          child: TextButton(
                            onPressed: () {
                              if (mounted) {
                                setState(
                                  () {
                                    clicked('9');
                                  },
                                );
                              }
                            },
                            child: const Text(
                              "9",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        Container(
                          width: 75,
                          height: 75,
                          decoration: BoxDecoration(
                            color: Colors.grey[850],
                            borderRadius: BorderRadius.circular(
                              75,
                            ),
                          ),
                          child: TextButton(
                            onPressed: () {
                              if (mounted) {
                                setState(
                                  () {
                                    clicked('6');
                                  },
                                );
                              }
                            },
                            child: const Text(
                              "6",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        Container(
                          width: 75,
                          height: 75,
                          decoration: BoxDecoration(
                            color: Colors.grey[850],
                            borderRadius: BorderRadius.circular(
                              75,
                            ),
                          ),
                          child: TextButton(
                            onPressed: () {
                              if (mounted) {
                                setState(
                                  () {
                                    clicked('3');
                                  },
                                );
                              }
                            },
                            child: const Text(
                              "3",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        Container(
                          width: 75,
                          height: 75,
                          decoration: BoxDecoration(
                            color: Colors.grey[850],
                            borderRadius: BorderRadius.circular(
                              75,
                            ),
                          ),
                          child: TextButton(
                            onPressed: () {
                              if (mounted) {
                                setState(
                                  () {
                                    clicked('.');
                                  },
                                );
                              }
                            },
                            child: const Text(
                              ".",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Container(
                          width: 75,
                          height: 75,
                          decoration: BoxDecoration(
                            color: Colors.grey[900],
                            borderRadius: BorderRadius.circular(
                              75,
                            ),
                          ),
                          child: TextButton(
                            onPressed: () {
                              if (mounted) {
                                setState(
                                  () {
                                    clicked('x');
                                  },
                                );
                              }
                            },
                            child: const Text(
                              "X",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        Container(
                          width: 75,
                          height: 75,
                          decoration: BoxDecoration(
                            color: Colors.grey[850],
                            borderRadius: BorderRadius.circular(
                              75,
                            ),
                          ),
                          child: TextButton(
                            onPressed: () {
                              if (mounted) {
                                setState(
                                  () {
                                    clicked('-');
                                  },
                                );
                              }
                            },
                            child: const Text(
                              "-",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        Container(
                          width: 75,
                          height: 75,
                          decoration: BoxDecoration(
                            color: Colors.grey[850],
                            borderRadius: BorderRadius.circular(
                              75,
                            ),
                          ),
                          child: TextButton(
                            onPressed: () {
                              if (mounted) {
                                setState(
                                  () {
                                    clicked('+');
                                  },
                                );
                              }
                            },
                            child: const Text(
                              "+",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        Container(
                          width: 75,
                          height: 165,
                          decoration: BoxDecoration(
                            color: Colors.indigo,
                            borderRadius: BorderRadius.circular(
                              75,
                            ),
                          ),
                          child: TextButton(
                            onPressed: () {
                              if (mounted) {
                                setState(
                                  () {
                                    clicked('=');
                                  },
                                );
                              }
                            },
                            child: const Text(
                              "=",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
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
      isResultDisplayed = false;
    }

    if (button == '=') {
      if (expression.isNotEmpty) {
        evaluateExpression();
      }
      return;
    }

    bool isOperator(String char) => char == 'x' || char == '+' || char == '/' || char == '-' || char == '%';

    if (isOperator(button)) {
      isResultDisplayed = false;
      if (expression.isEmpty) {
        if (button == '-') {
          expression = '-';
          showExp = '-';
        }
        return;
      }

      String lastChar = expression.substring(expression.length - 1);
      if (button == 'x' || button == '+' || button == '/' || button == '%') {
        // Replace all trailing operators with the new one
        while (expression.isNotEmpty && (expression.endsWith('*') || expression.endsWith('+') || expression.endsWith('/') || expression.endsWith('-') || expression.endsWith('%'))) {
          expression = expression.substring(0, expression.length - 1);
          showExp = showExp.substring(0, showExp.length - 1);
        }
        String op = button == 'x' ? '*' : button;
        expression += op;
        showExp += button;
      } else if (button == '-') {
        // Allow '-' after '*', '/', or '+' for negative numbers, but not after another '-'
        if (lastChar == '-') {
          // Replace last '-' with '-' (no change) or just do nothing
        } else {
          expression += '-';
          showExp += '-';
        }
      }
    } else if (button == '.') {
      if (isResultDisplayed) {
        expression = '0.';
        showExp = '0.';
        isResultDisplayed = false;
      } else {
        // Find current number (after last operator)
        String lastNum = expression.split(RegExp(r'[*+/-]')).last;
        if (!lastNum.contains('.')) {
          if (lastNum.isEmpty) {
            expression += '0.';
            showExp += '0.';
          } else {
            expression += '.';
            showExp += '.';
          }
        }
      }
    } else {
      // It's a number (0-9 or 00)
      if (isResultDisplayed) {
        expression = button == '00' ? '0' : button;
        showExp = button == '00' ? '0' : button;
        isResultDisplayed = false;
      } else {
        String lastNum = expression.split(RegExp(r'[*+/-]')).last;
        if (lastNum == '0') {
          if (button != '00') {
            expression = expression.substring(0, expression.length - 1) + button;
            showExp = showExp.substring(0, showExp.length - 1) + button;
          }
        } else {
          expression += button;
          showExp += button;
        }
      }
    }

    if (expression.contains(RegExp(r'[+/*%-]'))) {
      clickEvaluation();
    } else {
      setState(() {
        result = '';
      });
    }
  }

  String _getCleanExpression() {
    String evalExpr = expression;
    while (evalExpr.isNotEmpty && (evalExpr.endsWith('*') || evalExpr.endsWith('+') || evalExpr.endsWith('/') || evalExpr.endsWith('-') || evalExpr.endsWith('%'))) {
      evalExpr = evalExpr.substring(0, evalExpr.length - 1);
    }
    return evalExpr;
  }

  void evaluateExpression() {
    try {
      String evalExpr = _getCleanExpression();
      if (evalExpr.isEmpty) return;

      Parser p = Parser();
      Expression exp = p.parse(evalExpr);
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
          isResultDisplayed = true;
        },
      );
    } catch (e) {
      setState(() {
        showExp = "Expression Error";
        isResultDisplayed = false;
      });
    }
  }

  void backspace() {
    if (expression.isNotEmpty) {
      expression = expression.substring(0, expression.length - 1);
      showExp = showExp.substring(0, showExp.length - 1);
      isResultDisplayed = false;
      if (expression.contains(RegExp(r'[+/*%-]'))) {
        clickEvaluation();
      } else {
        result = '';
      }
    }
  }

  void clickEvaluation() {
    try {
      String evalExpr = _getCleanExpression();
      if (evalExpr.isEmpty || !evalExpr.contains(RegExp(r'[+/*%-]'))) {
        setState(() {
          result = '';
        });
        return;
      }

      Parser p = Parser();
      Expression exp = p.parse(evalExpr);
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
      setState(() {
        result = "";
      });
    }
  }
}
