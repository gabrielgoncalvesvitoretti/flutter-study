import 'package:flutter/material.dart';
import 'package:flutter_sandbox/story_add_button_widget.dart';
import 'package:flutter_sandbox/story_button_widget.dart';
import 'package:gradient_borders/gradient_borders.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int vezes = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: const Text(
          'Home',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color.fromARGB(197, 255, 82, 82),
        onPressed: () {
          setState(() {
            vezes++;
          });
        },
        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),
      body: Column(
        children: [
          const SizedBox(
            height: 70,
            child: ListViewStories(),
          ),
          SizedBox(
            height: 50,
            child: Center(
              child: Text('Vezes: $vezes'),
            ),
          ),
          InkWell(
            onTap: ()=> debugPrint('Clicado'),
            child: Container(
              height: 500,
              width: 300,
              decoration: const BoxDecoration(
                border: GradientBoxBorder(
                  width: 2.5,
                  gradient: LinearGradient(
                    colors: [Colors.red, Colors.green],
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}

class ListViewStories extends StatelessWidget {
  const ListViewStories({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemBuilder: (context, index) {
        if (index == 0) {
          return const StoryAddButtonWidget();
        }
        return const StoryButtonWidget();
      },
    );
  }
}
