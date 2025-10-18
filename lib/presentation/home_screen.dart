import 'package:flutter/material.dart';
import 'package:parcial2_dev_mobile/presentation/screen/idioma.dart';
import 'package:parcial2_dev_mobile/presentation/screen/personalizacion.dart';
import 'package:parcial2_dev_mobile/presentation/screen/ayuda.dart'; 

class MyHome extends StatefulWidget {
  const MyHome({super.key});

  @override
  State<MyHome> createState() => _MyHomeState();
}

class _MyHomeState extends State<MyHome> {

  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const Center(
      child: Text('Estás en Home',
        style: TextStyle(fontSize: 25),
      ),
    ),
    const Idioma(),
    const Personalizacion(),
    const Ayuda(),
  ];

  final List<String> _titles = [
    'Home Screen',
    'Idioma',
    'Personalización',
    'Ayuda',
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    Navigator.pop(context); // Cerrar el drawer
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedIndex], 
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      drawer: Drawer(
        backgroundColor: Colors.grey[300],
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.white,
              ),
              child: Center(
                child: Container(
                  width: 300,
                  height: 300,
                  child: Image.network(
                    'https://external-content.duckduckgo.com/iu/?u=https%3A%2F%2Ftse4.mm.bing.net%2Fth%2Fid%2FOIP.wQCCi4tfGhZMw-rFB3aLsgHaHa%3Fcb%3D12%26pid%3DApi&f=1&ipt=85929bf07bc09be02b0ca5b54eb26c5796b20c53d51dc028fbfc145f3b9b7857&ipo=images'
                  ),
                )
              )
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text('Home'),
              selected: _selectedIndex == 0,
              onTap: () => _onItemTapped(0),
            ),
            ListTile(
              leading: Icon(Icons.language),
              title: Text('Idioma'),
              selected: _selectedIndex == 1,
              onTap: () => _onItemTapped(1),
            ),
            ListTile(
              leading: Icon(Icons.palette),
              title: Text('Personalización'),
              selected: _selectedIndex == 2,
              onTap: () => _onItemTapped(2),
            ),
            ListTile(
              leading: Icon(Icons.help),
              title: Text('Ayuda'),
              selected: _selectedIndex == 3,
              onTap: () => _onItemTapped(3),
            ),
          ],
        ),
      ),
      body: _screens[_selectedIndex],
    );
  }
}