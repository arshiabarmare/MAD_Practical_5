import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculator',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Simple Calculator'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  TextEditingController num1 = TextEditingController();
  TextEditingController num2 = TextEditingController();

  double result = 0;
  String message = "";

  void calculate(String op) {
    try {
      double a = double.parse(num1.text);
      double b = double.parse(num2.text);

      setState(() {
        message = "";

        if (op == '+') {
          result = a + b;
        }
        else if (op == '-') {
          result = a - b;
        }
        else if (op == '*') {
          result = a * b;
        }
        else if (op == '/') {
          if (b == 0) {
            throw Exception("Cannot divide by zero!");
          }
          else {
            result = a / b;
          }
        }
      });
    }
    catch (e) {
      setState(() {
        message = "Invalid input or division by zero!";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            TextField(
              controller: num1,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                hintText: "Enter First Number",
              ),
            ),

            SizedBox(height: 20),

            TextField(
              controller: num2,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                hintText: "Enter Second Number",
              ),
            ),

            SizedBox(height: 20),

            Row(
              children: [

                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      calculate('+');
                    },
                    child: const Text("ADD"),
                  ),
                ),

                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      calculate('-');
                    },
                    child: const Text("SUB"),
                  ),
                ),

                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      calculate('*');
                    },
                    child: const Text("MUL"),
                  ),
                ),

                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      calculate('/');
                    },
                    child: const Text("DIV"),
                  ),
                ),

              ],
            ),

            SizedBox(height: 20),

            Text(message.isEmpty ? "Result: $result" : message),

          ],
        ),
      ),
    );
  }
}