import 'package:material_ui/material_ui.dart';
class ProfileInfo extends StatelessWidget{
  final int likeCount;
  final VoidCallback onLike;
  const ProfileInfo({
    super.key,
    required this.likeCount,
    required this.onLike,
    });
  @override
  Widget build(BuildContext context) {
    return Container(
            width: 300,
            height: 500,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 50,
                backgroundColor: Colors.deepOrange,
                child: Text('S',
                style: TextStyle(
                color: Colors.white,
                fontSize: 35,
                ),
                ),
              ),
              SizedBox(height: 20,
              ),
              Text('Sedra Askar', 
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Colors.black
              ),
              ),
              SizedBox(height: 10,
              ),
              Text('Computer Engineer',
              style: TextStyle(
                fontSize: 18,
                color: const Color.fromARGB(255, 60, 60, 61)
              ),
              ),
              SizedBox(height: 10,
              ),
              Divider(
                color: Colors.grey.shade300,
                thickness: 1,
                height: 30,
                indent: 20,
                endIndent: 20,
              ),
              SizedBox(height: 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.email,
                    color: Colors.black,
                    size: 20,
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Text('sedra@gmail.com',
                  style: TextStyle(
                    fontSize: 16,
                    color:  const Color.fromARGB(255, 60, 60, 61),
                  ),
                  ),
            ],
              ),
              SizedBox(
                    width: 10,
                  ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                   Icon(
                    Icons.location_on,
                    color: Colors.black,
                    size: 20,
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Text('Bekaa, Lebanon',
                  style: TextStyle(
                    fontSize: 16,
                    color: const Color.fromARGB(255, 60, 60, 61),
                  ),
                  ),
            ],
              ),
               SizedBox(height: 10,
              ),
              Divider(
                color: Colors.grey.shade300,
                thickness: 1,
                height: 30,
                indent: 20,
                endIndent: 20,
              ),
              SizedBox(height: 10,
              ),
              Row(mainAxisAlignment: MainAxisAlignment.center,
              children: [
              IconButton(
              onPressed: onLike, 
              icon: Icon(Icons.favorite,
              color: Colors.red,),
              ),
              Text('$likeCount Likes'),
          ],
        ),
            ],),
          );
  }
} 


class HomeView extends StatefulWidget{
  const HomeView({super.key});
  @override
  State<StatefulWidget> createState() => _HomeViewState();

}
class  _HomeViewState extends State<HomeView>{
  int _likeCount = 0;
 
  void _likeCounter(){
    setState(() {
      _likeCount++;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color.fromARGB(255, 55, 57, 59),
        body: Center(
        child: Column(
        children: [
        ProfileInfo(
          likeCount: _likeCount,
          onLike: _likeCounter,
        ),
       
      ],
        ),
        ),
    );
  }
}


