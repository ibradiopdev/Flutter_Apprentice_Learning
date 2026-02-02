// Import the Flutter Material Design library, which provides pre-built UI components like buttons, text, and layouts.
import 'package:flutter/material.dart';
import 'recipe.dart';
import 'recipe_detail.dart';

// The main function is the entry point of the app. It runs the app by calling runApp with the root widget.
void main() {
  runApp(const RecipesApp());
}

// MyApp is a StatelessWidget, meaning it doesn't change over time. It's the root of the app.
class RecipesApp extends StatelessWidget {
  const RecipesApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    // Create a base theme
    final ThemeData theme = ThemeData();
    // Return a MaterialApp, which is the root widget for Material Design apps.
    // It provides navigation, theming, and other app-level configurations.
    return MaterialApp(
      // The title of the app, shown in the task manager or app switcher.
      title: 'Recipe Calculator',
      // Define the app's theme, using a color scheme generated from a seed color.
      theme: theme.copyWith(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.greenAccent),
      ),
      // The home screen of the app, which is an instance of MyHomePage.
      home: const MyHomePage(title: 'Recipe Calculator'),
    );
  }
}

// MyHomePage is a StatefulWidget, meaning it can change over time. It holds the state for the counter.
class MyHomePage extends StatefulWidget {
  // Constructor for MyHomePage, requiring a title parameter.
  const MyHomePage({super.key, required this.title});
  // The title to display in the app bar.
  final String title;
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  Widget buildRecipeCard(Recipe recipe) {
    return Card(
      // 1
      elevation: 2.0,
      // 2
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
      // 3
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        // 4
        child: Column(
          children: <Widget>[
            Image(image: AssetImage(recipe.imageUrl)),
            // 5
            const SizedBox(height: 14.0),
            // 6
            Text(
              recipe.label,
              style: const TextStyle(
                fontSize: 20.0,
                fontWeight: FontWeight.w700,
                fontFamily: 'Palatino',
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    //1
    return Scaffold(
      //2
      appBar: AppBar(title: Text(widget.title)),
      //3
      body: SafeArea(
        //TO DO : Replace child: container()
        //4
        child: ListView.builder(
          //5
          itemCount: Recipe.samples.length,
          //6
          itemBuilder: (BuildContext context, int index) {
            /// 7
            return GestureDetector(
              // 8
              onTap: () {
                // 9
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      // 10
                      //TO DO: Replace return with return RecipeDetail()
                      return RecipeDetail(recipe: Recipe.samples[index]);
                    },
                  ),
                );
              },
              // 11
              child: buildRecipeCard(Recipe.samples[index]),
            );
          },
        ),
      ),
    );
  }

  // TO DO: Add buildRecipecard() her
}
