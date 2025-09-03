import 'package:flutter/material.dart';

class AnimatedBottomNavBar extends StatefulWidget {
  @override
  _AnimatedBottomNavBarState createState() => _AnimatedBottomNavBarState();
}

class _AnimatedBottomNavBarState extends State<AnimatedBottomNavBar> {
  int _selectedIndex = 0;

  // Liste des pages à afficher
  final List<Widget> _pages = [
    Center(child: Text("Page 1", style: TextStyle(fontSize: 30))),
    Center(child: Text("Page 2", style: TextStyle(fontSize: 30))),
    Center(child: Text("Page 3", style: TextStyle(fontSize: 30))),
    //Center(child: Text("Page 4", style: TextStyle(fontSize: 30))),
  ];

  // Liste des icônes et titres
  final List<BottomNavigationBarItem> _navBarItems = [
    BottomNavigationBarItem(icon: Icon(Icons.home), label: '',activeIcon: AnimatedScale(scale: 1.2, duration: Duration(milliseconds: 300),child: Row(mainAxisAlignment: MainAxisAlignment.center,crossAxisAlignment: CrossAxisAlignment.center,mainAxisSize:MainAxisSize.max,children: [Icon(Icons.home),Text("Home")],))),
    BottomNavigationBarItem(icon: Icon(Icons.search), label: '',activeIcon: AnimatedScale(scale: 1.2, duration: Duration(milliseconds: 300),child: Row(mainAxisAlignment: MainAxisAlignment.center,children: [Icon(Icons.search),Text("Recherche")],))),
    BottomNavigationBarItem(icon: Icon(Icons.notifications), label: '',activeIcon: AnimatedScale(scale: 1.2, duration: Duration(milliseconds: 300),child: Row(mainAxisAlignment: MainAxisAlignment.center,children: [Icon(Icons.notifications),Text("Notifications")],))),
    //BottomNavigationBarItem(icon: Icon(Icons.person), label: ''/*,activeIcon: AnimatedScale(scale: 1.1, duration: Duration(milliseconds: 300),child: Row(mainAxisAlignment: MainAxisAlignment.center,children: [Icon(Icons.search),Text("Profil")],))*/),
  ];

  // Gère le changement d'index
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Bottom NavBar Stylé"),
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.red,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: _navBarItems,
      ),
    );
  }
}

// Widget personnalisé pour le BottomNavigationBar animé
class AnimatedBottomNavigationBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemTapped;
  final List<BottomNavigationBarItem> items;

  const AnimatedBottomNavigationBar({
    required this.selectedIndex,
    required this.onItemTapped,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        color: Colors.blueAccent,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: Offset(0, -5),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: onItemTapped,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.transparent,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        items: List.generate(items.length, (index) {
          return BottomNavigationBarItem(
            icon: AnimatedScale(
              scale: selectedIndex == index ? 1.5 : 1.0,
              duration: Duration(milliseconds: 200),
              child: items[index].icon,
            ),
            label: items[index].label,
          );
        }),
      ),
    );
  }
}
