import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      debugShowCheckedModeBanner: false,
      home: const MyHomePage(title: "BMI App"),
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
  var weightController = TextEditingController();
  var fittController = TextEditingController();
  var inchControllaer = TextEditingController();

  var result = "";
  var bgcolor = const Color.fromARGB(255, 209, 214, 238);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("BMI Calculator"),
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 25,
          fontWeight: FontWeight.bold,
        ),

        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 48, 45, 206),
      ),

      body: Container(
        color: bgcolor,
        child: Center(
          child: Container(
            width: 300,

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Welcome!",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20),

                TextField(
                  controller: weightController,
                  decoration: InputDecoration(
                    label: Text("Weight in kg."),
                    prefixIcon: Icon(Icons.line_weight),
                  ),
                  keyboardType: TextInputType.number,
                ),

                SizedBox(height: 10),

                TextField(
                  controller: fittController,
                  decoration: InputDecoration(
                    label: Text("Height in feet."),
                    prefixIcon: Icon(Icons.height),
                  ),
                  keyboardType: TextInputType.number,
                ),

                SizedBox(height: 10),

                TextField(
                  controller: inchControllaer,
                  decoration: InputDecoration(
                    label: Text("Height in inches"),
                    prefixIcon: Icon(Icons.height),
                  ),
                  keyboardType: TextInputType.number,
                ),

                SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () {
                    var weight = weightController.text.toString();
                    var fit = fittController.text.toString();
                    var inch = inchControllaer.text.toString();

                    if (weight != "" && fit != "" && inch != "") {
                      var i = int.parse(inch);
                      var f = int.parse(fit);
                      var w = int.parse(weight);

                      var tinch = (f * 12) + i;
                      var tcm = (tinch * 2.54);
                      var tmetter = tcm / 100;
                      var bmi = w / (tmetter * tmetter);

                      var cmnt = "";
                      Color SelectedColor;
                      if (bmi < 18.5) {
                        cmnt =
                            "Your bmi is ${bmi.toStringAsFixed(2)}(Too low).";
                        SelectedColor = Colors.yellow.shade300;
                      } else if (bmi >= 25) {
                        cmnt =
                            "Your bmi is ${bmi.toStringAsFixed(2)} (Too high).";
                        SelectedColor = Colors.red.shade300;
                      } else {
                        cmnt =
                            "Your bmi is ${bmi.toStringAsFixed(2)}(Healthy).";
                        SelectedColor = Colors.green.shade300;
                      }
                      setState(() {
                        result = "$cmnt ";
                        bgcolor = SelectedColor;
                      });
                    } else {
                      (setState(() {
                        result = "Please fill all the required fields.";
                        bgcolor = Colors.orange.shade300;
                      }));
                    }
                  },

                  child: Text("Calculate"),
                ),
                SizedBox(height: 15),

                Text(
                  result,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
