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
  double get firstValue => double.tryParse(firstController.text) ?? 0; //Преобразует текст в число. Если пользователь ввел ерунду - будет 0
  double get secondValue => double.tryParse(secondController.text) ?? 0;


  void resetCalculator() { // Метод который очищает поля и обнуляет результат
    setState(() { //Обновляет и перерисовывает виджет
      firstController.clear();
      secondController.clear();
      result = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(  //Scaffold - каркас (скелет) экрана, создает стандартную структуру: верхняя панель (AppBar), тело экрана (body), фон, кнопки, меню и т.д.
      backgroundColor: const Color.fromARGB(255, 255, 215, 228),
      appBar: AppBar( //AppBar - верхняяя панель приложения: заговолок, кнопки назад, меню
        title: Text('Mini calculator'),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 255, 103, 154),
      ),
      body: Padding(padding: EdgeInsets.all(20),
      //Padding - отступы от краев экрана, чтобы элементы не прилипали к краям
      child: Column( //Column - вертикальное расположение элементов, располагает виджеты сверху вниз
      //child - один вложенный элемент
        mainAxisAlignment: MainAxisAlignment.center,
        children: [ //children - список дочерних элементов внутри Column или Row [Text(...), SizedBox(...), Row(...),]
        //Column = children (много)
        //Container = child (один)

// ----------- ПЕРВОЕ ЧИСЛО -----------        
          TextField( //TextField - поле ввода числа с клавиатуры
            controller: firstController,
            keyboardType: TextInputType.number, //keyboardType - тип клавиатуры (number - числа, text - текст, emailAddress - с @ и точкой)
            decoration: InputDecoration(
              labelText: 'First number', //labelText - подпись внутри поля ввода
              border: OutlineInputBorder(), //border - граница (рамка) вокруг поля ввода, чтобы TextField выглядел как "коробка", а не просто строка текста
              //OutlineInputBorder() - тип рамки - прямоугольник с обводкой
            ),
          ),
          SizedBox(height: 16), //SizedBox - пустое пронстранство, создает отступы между элементами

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
          Row( //Row - располагает элементы по горизонтали
            mainAxisAlignment: MainAxisAlignment.spaceEvenly, //Равные расстояния между всеми элементами и краями
            children: [ 
              ElevatedButton( // Кнопка
              onPressed: () { //onPressed - что происходит при нажатии
                setState(() { //"Состояние изменилось - перерисуй экран". Без setState() числа бы не менялись, но на экране ничего не обновлялось 
                  result = firstValue + secondValue;
                });
              }, 
              child: Text('+', style: TextStyle(fontSize: 24),), //child - что внутри кнопки (текст, иконка)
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
          Container( //Container - коробка в которой можно задать: цвет, размер, фон, рамки, тень
            width: double.infinity,
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration( //BoxDecoration - оформление Container
              color: Colors.pink.shade200,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              'Result: $result',
              textAlign: TextAlign.center, //Выравнивание текста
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