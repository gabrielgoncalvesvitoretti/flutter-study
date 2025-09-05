import 'package:flutter/material.dart';

class WidgetsPage extends StatelessWidget {
  const WidgetsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: const Text('Widgets'),
      ),
      body: const Center(
        child: Column(
          children: [
            WidgetSemEstado(),
            SizedBox(
              height: 20,
            ),
            WidgetComEstado(),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(
            label: 'Home',
            icon: Icon(Icons.home),
          ),
          BottomNavigationBarItem(
            label: 'Settings',
            icon: Icon(Icons.settings),
          ),
        ],
      ),
    );
  }
}

class WidgetSemEstado extends StatelessWidget {
  const WidgetSemEstado({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
          'Esse Widget é sem estado pois ele não vai ser alterado, e também porque é um texto'),
    );
  }
}

class WidgetComEstado extends StatefulWidget {
  const WidgetComEstado({super.key});

  @override
  State<WidgetComEstado> createState() => _WidgetComEstadoState();
}

class _WidgetComEstadoState extends State<WidgetComEstado> {
  int _counter = 0;
  void incrementCounter() {
    setState(() {
      _counter++;
      debugPrint('Incrementando');
    });
  }

  void decrementCounter() {
    setState(() {
      _counter--;
      debugPrint('Decrementando');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Counter $_counter'),
        ElevatedButton(
          onPressed: () {
            incrementCounter();
          },
          child: const Icon(Icons.add),
        ),
        ElevatedButton(
            onPressed: () {
              decrementCounter();
            },
            child: const Icon(Icons.remove))
      ],
    );
  }
}
