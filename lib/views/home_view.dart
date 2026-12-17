import 'package:material_ui/material_ui.dart';
class HomeView extends StatelessWidget{
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color.fromARGB(255, 112, 175, 242),
        body: Center(
          child: Container(
            width: 300,
            height: 180,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Sedra Askar', 
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: const Color.fromARGB(255, 3, 1, 41)
              ),),
              SizedBox(height: 10,
              ),
              Text('Computer Engineer',
              style: TextStyle(
                fontSize: 18,
                color: const Color.fromARGB(255, 3, 1, 41)
              ),
              ),
            ],)
          ),
        )
      );
  }
} 