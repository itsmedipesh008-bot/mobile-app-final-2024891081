import 'package:material_ui/material_ui.dart';

import 'app_info.dart';
import 'screens/favorites_screen.dart';
import 'screens/home_screen.dart';
import 'screens/search_screen.dart';

void main() {
  runApp(const RecipeApp());
}

/// The root widget. It only sets up the theme and the first screen.
class RecipeApp extends StatelessWidget {
  const RecipeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppInfo.appName,
      debugShowCheckedModeBanner: false,
      // Our own color theme, generated from one seed color.
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppInfo.seedColor),
        useMaterial3: true,
      ),
      home: const MainShell(),
    );
  }
}

/// Holds the bottom navigation bar with three tabs: Home, Search, Favorites.
/// It is a StatefulWidget because it must remember which tab is selected.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0; // 0 = Home, 1 = Search, 2 = Favorites

  @override
  Widget build(BuildContext context) {
    // A new screen is built each time the tab changes, so the Favorites
    // screen always reloads the latest saved favorites.
    final Widget body;
    if (_selectedIndex == 0) {
      body = const HomeScreen();
    } else if (_selectedIndex == 1) {
      body = const SearchScreen();
    } else {
      body = const FavoritesScreen();
    }

    return Scaffold(
      body: body,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.search), label: 'Search'),
          NavigationDestination(icon: Icon(Icons.favorite), label: 'Favorites'),
        ],
      ),
    );
  }
}
