import 'package:flutter/material.dart';

void main() => runApp(CalculatorApp());

// Корневой виджет приложения (StatelessWidget)
class CalculatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
   return MaterialApp(
    debugShowCheckedModeBanner: false,
    home: CalculatorScreen(
    ),
   );
  }
}

//// Экран калькулятора (StatefulWidget)
class CalculatorScreen extends StatefulWidget {
//StatefulWidget - это виджет, который может менять данные и перерисовываться при изменении.
//StatefulWidget используется когда UI зависит от изменяемых данных.
  @override
  CalculatorScreenState createState() => CalculatorScreenState();

}
// State-класс — хранит состояние калькулятора
class CalculatorScreenState extends State<CalculatorScreen> { 

// Контроллеры для полей ввода
  final TextEditingController firstController = TextEditingController();//Позволяет управлять текстом. Tолько StatefulWidget
  final TextEditingController secondController = TextEditingController();

//TextEditingController - это объект-контроллер, который позволяет управлять текстом в TextField и получать введённые пользователем данные. Это “мост” между полем ввода и кодом.
//С TextEditingController можно: получить введённый текст, изменить его, очистить поле, отслеживать изменения
//TextEditingController - используется только в StatefulWidget, потому что контроллер хранит состояние, поле ввода может меняться. В StatelessWidget использовать нельзя (ошибка логики).
//TextEditingController — это пульт управления TextField, через него Flutter получает и изменяет введённый текст.

  double result = 0;

// Получение чисел из полей
  double get firstValue => double.tryParse(firstController.text) ?? 0;
  double get secondValue => double.tryParse(secondController.text) ?? 0;

  void resetCalculator() {
    setState(() { //Обновляет и перерисовывает виджет
      firstController.clear();
      secondController.clear();
      result = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 215, 228),
      appBar: AppBar(
        title: Text('Mini calculator'),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 255, 103, 154),
      ),
      body: Padding(padding: EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
// ----------- ПЕРВОЕ ЧИСЛО -----------        
          TextField(
            controller: firstController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: 'First number',
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 16),

// ----------- ВТОРОЕ ЧИСЛО -----------
          TextField(
            controller: secondController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: 'Second number',
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 24),

// ----------- КНОПКИ +  −  СБРОС -----------
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
              onPressed: () {
                setState(() {
                  result = firstValue + secondValue;
                });
              }, 
              child: Text('+', style: TextStyle(fontSize: 24),),
              ),

              ElevatedButton(
              onPressed: () {
                setState(() {
                  result = firstValue - secondValue;
                });
              }, 
              child: Text('-', style: TextStyle(fontSize: 24),),
              ),

              ElevatedButton(
              onPressed: () {
                setState(() {
                  result = firstValue * secondValue;
                });
              },
               child: Text('×', style: TextStyle(fontSize: 24),),
               ),

              ElevatedButton(
              onPressed: () {
                 setState(() {
                  if (secondValue == 0) { //Проверочка :)
                    result = 0;
                  } else {
                    result = firstValue / secondValue;
                  }
                });
              },
               child: Text('÷', style: TextStyle(fontSize: 24),),
               ),

              ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 255, 152, 186),
              ),
              onPressed: resetCalculator,
              child: Text('Reset', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
          SizedBox(height: 30),

// ----------- РЕЗУЛЬТАТ -----------
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.pink.shade200,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              'Result: $result',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      ),
    );
  }

}