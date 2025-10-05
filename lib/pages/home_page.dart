

import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String title = "Hola a todos";

  Future<String> getTitleAsync(){
    return Future.delayed(Duration(seconds: 3), () => "Los inocentes");
  }

  Future<void> fetchTitle() async{
    getTitleAsync().then((value){
      title = value;
      setState(() {});
    });
  }

  Future<void> fetchTitle2() async{
    title = await getTitleAsync();
    setState(() {});
  }


  @override
  void initState(){
    //fetchTitle();
    fetchTitle2();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    /* getTitleAsync().then((value){
      title = value;
      setState(() {});
    }); */
    return Scaffold(
      /*
       appBar: AppBar(title: Text('Future'),),
       body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(title,style: TextStyle(fontSize: 50)),
            ElevatedButton(
              onPressed: (){
              title = 'Mi planta de naranja lima';
              setState(() {});
            }, child: Text("Cambiar titulo")),
          ],
        ),
      ), 
      */
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30, vertical: 50),
          child: Column(
            children: [
              Column(
                children: [
                  Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQjdrRZ1vbq_qDdAL_FFfRecBroXL362CHAAw&s",
                          height: 45,
                          width: 45
                        ),
                      ),
                      Text('Elliot Thomson')
                    ],
                  )                  
                ],               

              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Notable works",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Based on the popularity of articles",
                    style: TextStyle(color: Colors.grey),
                  ),
                  SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.network(
                                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTD6lJ1fXm4lJRgCCd_q0EKKBeG7ITOq_aUK4Vg5-X0KzYF6B0h1qE9ePJCLqf167RUTJQ&usqp=CAU",
                                height: 120,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(height: 6),
                            Text("Nature",
                                style: TextStyle(fontSize: 12, color: Colors.grey)),
                            Text(
                              "Let us plant more trees\nfrom this year",
                              maxLines: 2,
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.network(
                                "https://www.boletomachupicchu.com/gutblt/wp-content/uploads/2023/04/machu-picchu-informacion-full.jpg",
                                height: 120,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(height: 6),
                            Text("Travel",
                                style: TextStyle(fontSize: 12, color: Colors.grey)),
                            Text(
                              "These are the top places\nin world to visit",
                              maxLines: 2,
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              )              
            ],
          )
        ),
      )
      );
  }
}