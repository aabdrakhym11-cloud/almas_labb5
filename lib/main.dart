import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  bool showFirstImage = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Discount 20%'),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          
          Image.asset(
             'assets/images/1.jpg',
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover, 
          ),

         
          Container(
            color: Colors.black.withOpacity(0.5),
          ),

          
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'All About Balance',
                  style: TextStyle(fontSize: 24, color: Colors.white),
                ),
                SizedBox(height: 20),
                Container(
                  color: Colors.blue,
                  height: 100,
                  width: 200,
                  child: Center(
                    child: Text(
                      'AAB proteins',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'WhatsApp: 87752970000',
                      style: TextStyle(color: Colors.white),
                    ),
                    SizedBox(width: 10),
                    Icon(Icons.fitness_center_outlined, color: Colors.white),
                  ],
                ),
                SizedBox(height: 20),
                Text(
                  'AAB proteins by BioTechUSA',
                  style: TextStyle(color: Colors.white),
                ),
                SizedBox(height: 30),

                
                ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('SnackBar is shown!')),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 202, 48, 99),
                    fixedSize: Size(200, 50),
                  ),
                  child: Text(
                    'Instagram',
                    style: TextStyle(fontSize: 16, color: Colors.yellow),
                  ),
                ),

                SizedBox(height: 10),

                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => SecondScreen()),
                    );
                  },
                  style: TextButton.styleFrom(
                    fixedSize: Size(200, 50),
                    backgroundColor: const Color.fromARGB(0, 2, 0, 109),
                  ),
                  child: Text(
                    'Stock and Price',
                    style: TextStyle(fontSize: 16, color: const Color.fromARGB(255, 167, 212, 235)),
                  ),
                ),

                SizedBox(height: 10),

                OutlinedButton(
                  onPressed: () {
                    setState(() {
                      showFirstImage = !showFirstImage;
                    });
                  },
                  style: OutlinedButton.styleFrom(
                    fixedSize: Size(200, 50),

side: BorderSide(color: Colors.black),
                    backgroundColor: Colors.transparent,
                  ),
                  child: Text(
                    'Whatsapp',
                    style: TextStyle(fontSize: 16, color: const Color.fromARGB(255, 2, 182, 11)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SecondScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Stock and Price'),
          bottom: TabBar(
            tabs: [
              Tab(
                icon: Icon(Icons.medication),
                text: 'Proteins',
              ),
              
              Tab(
                icon: Icon(Icons.currency_pound),
                text: 'Price',
                
              ),
              
            ],
          ),
        ),
        drawer: Drawer(
          child: new ListView(
            
            children: <Widget>[
             new DrawerHeader(
              margin: EdgeInsets.zero,
              padding: EdgeInsets.zero,
            child: UserAccountsDrawerHeader(accountName: Text("AAB Menu"),
             accountEmail:Text("aab.kz@gmail.com"),
             currentAccountPicture: Container(
              decoration: BoxDecoration(
                shape: BoxShape.rectangle,
                color: Colors.blue,
              )

             ),
             )
                
              ),
              ListTile(
                leading: Icon(Icons.home),
                title: Text('Home'),
                onTap: () {
                
                  
                },
              ),
              ListTile(
                leading: Icon(Icons.price_check),
                title: Text('Stock and Price'),
                onTap: () {
                  
                },
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            Stack(
              children: [
                Opacity(
                  opacity: 0.2,
                  child: Image.asset(
                    'assets/images/1.jpg',
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
               
                ListView(
                  padding: EdgeInsets.all(16),
                  children: [
                    ListTile(
                      title: Text('Whey Protein 1kg >> 8pcs'),
                      leading: Icon(Icons.fitness_center),
                    ),
                    ListTile(
                      title: Text('Creatine 300g >> 8pcs'),
                      leading: Icon(Icons.fitness_center),
                    ),
                   Card(
                      shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15.0)
                      ),
                      color: Colors.blue,
                     child: Column(
                      mainAxisSize: MainAxisSize.min, 
                      children: <Widget> [
                        const ListTile(
                          leading: Icon(Icons.fitness_center, size:60),
                          title: Text(
                                "BioTechUSA",
                                style: TextStyle(fontSize:30)
                          ),
                          subtitle: Text(
                            "The Best Proteins in KZ", 
                            style: TextStyle(fontSize: 16)
                          )
                        )
                      ]
                      ),
                    ),
                  ],
                ),
              ],
            ),
            GridView.extent(
  primary: false,
  padding: const EdgeInsets.all(16),
  crossAxisSpacing: 10,
  mainAxisSpacing: 10,
  maxCrossAxisExtent: 200.0,
  children: <Widget>[
    Container(
      padding: const EdgeInsets.all(8),
      child: const Text('Whey Protein\n27.900₸', style: TextStyle(fontSize: 18)),
      color: Colors.blue,
    ),
    Container(
      padding: const EdgeInsets.all(8),
      child: const Text('Creatine\n14.900₸', style: TextStyle(fontSize: 18)),
      color: Colors.green,
    ),
    Container(
      padding: const EdgeInsets.all(8),
      child: const Text('BCAA\n12.900₸', style: TextStyle(fontSize: 18)),
      color: Colors.orange,
    ),
    Container(
      padding: const EdgeInsets.all(8),
      child: const Text('IsoLate\n16.900₸', style: TextStyle(fontSize: 18)),
      color: Colors.purple,
    ),
    Container(
      padding: const EdgeInsets.all(8),
      child: const Text('Gainer\n12.900₸', style: TextStyle(fontSize: 18)),
      color: const Color.fromARGB(255, 5, 126, 25)
    )
  ],
),
          ],
        ),
      ),
      

    );
    
  }
}