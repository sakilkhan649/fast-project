import 'package:flutter/material.dart';
void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomePage(),
      debugShowCheckedModeBanner: false,
      title: 'Beautiful Home Page',
      theme: ThemeData(
        primarySwatch: Colors.teal,
      ),
    );
  }
}
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Home Page",style: TextStyle(color: Colors.black),),
        centerTitle: true,
        elevation: 5,
        actions: [
          IconButton(
            icon: Icon(Icons.notifications),onPressed: (){},
          )
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            UserAccountsDrawerHeader(accountName:Text ("Sakil Khan"), accountEmail:Text ("mdsakilkhan649@gmail.com"),
              currentAccountPicture: CircleAvatar(
                backgroundImage: AssetImage("images/profile.png"),
              ),
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text('Home'),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text('Settings'),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.logout),
              title: Text('Logout'),
              onTap: () {},
            ),
          ],
        ),
      ),
      body: Padding(
          padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Welcome Back",style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold),),
            SizedBox(height: 10,),
            Text("Here`s what`s happening today:",style: TextStyle(fontSize: 16,color: Colors.grey[700])),
            SizedBox(height: 20,),
            Expanded(
                child: GridView.count(
                    crossAxisCount:2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  children: [
                    _buildCard(Icons.person,"Profile",Colors.blue),
                    _buildCard(Icons.message,"Message",Colors.green),
                    _buildCard(Icons.settings,"Setting",Colors.orange),
                    _buildCard(Icons.info,"About",Colors.purple),
                  ],
                )
            )
          ],
        ),

    ),
      bottomNavigationBar:
      BottomNavigationBar(
          items:[
            BottomNavigationBarItem(icon: Icon(Icons.home),label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.search),label: "Search"),
            BottomNavigationBarItem(icon: Icon(Icons.person),label: "Profile"),
          ]
      ),


    );
  }
  Widget _buildCard(IconData icon,String title,Color color){
    return Card(
      shape:
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
              colors: [color.withOpacity(0.7),color],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon,size: 50,color: Colors.white),
              SizedBox(height: 10),
              Text(
                title,
                style: TextStyle(color: Colors.white,fontSize: 18),
              )
            ],
          ),
        ),
      ),
    );
  }
}
