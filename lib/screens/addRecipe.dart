import 'package:flutter/material.dart';
import 'package:recipeapp/screens/home.dart';
import 'package:recipeapp/services/api_services.dart';

class Addrecipe extends StatefulWidget {
  const Addrecipe({super.key});

  @override
  State<Addrecipe> createState() => _AddrecipeState();
}

class _AddrecipeState extends State<Addrecipe> {
  final _nameController = TextEditingController();
  final _ingredientController = TextEditingController();
  final _instructionController = TextEditingController();
  final _timeController = TextEditingController();

  Future<void> addRecipe() async {
    final ingredients = _ingredientController.text
        .split('\n')
        .map((ingredient) => ingredient.trim())
        .where((ingredient) => ingredient.isNotEmpty)
        .toList();
    final instructions = _instructionController.text
        .split('\n')
        .map((i) => i.trim())
        .where((i) => i.isNotEmpty)
        .toList();
    final time = int.tryParse(_timeController.text.trim()) ?? 0;

    final success = await ApiServices().addRecipe(
      _nameController.text.trim(),
      ingredients,
      instructions,
      time,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: success ? Text("Succes") : Text("failed"),
        backgroundColor: success ? Colors.green : Colors.red,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Recipe")),
      body: Container(
        alignment: Alignment.center,
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              alignment: Alignment.topLeft,
              padding: EdgeInsets.only(bottom: 10),
              child: Text(
                "Name",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                hintText: "e.g. Marghrita Pizza",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            SizedBox(height: 10),
            Container(
              alignment: Alignment.topLeft,
              padding: EdgeInsets.only(bottom: 10),
              child: Text(
                "Ingredients",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            TextField(
              controller: _ingredientController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "One Ingredient per line",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            SizedBox(height: 10),
            Container(
              alignment: Alignment.topLeft,
              padding: EdgeInsets.only(bottom: 10),
              child: Text(
                "Steps",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            TextField(
              controller: _instructionController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "One step per line",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            Container(
              alignment: Alignment.topLeft,
              padding: EdgeInsets.only(bottom: 10),
              child: Text(
                "Time (minutes)",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            TextField(
              controller: _timeController,
              decoration: InputDecoration(
                hintText: "30",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(top: 175),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  fixedSize: Size(350, 40),
                  backgroundColor: Colors.deepOrange,
                  foregroundColor: Colors.black,
                ),
                onPressed: addRecipe,
                child: Text("Save"),
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        onTap: (value) {
          switch (value) {
            case 0:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => HomePage()),
              );
              break;
            case 1:
            break;
            default:
          }
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "home"),
          BottomNavigationBarItem(icon: Icon(Icons.add), label: "Add"),
        ],
      ),
    );
  }
}
