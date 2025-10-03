import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Content1Task2(), // change this to test different tasks
  ));
}

//1: Understanding State
//Content 1 Task 2
class ProductCard extends StatelessWidget {
  final String productName;
  final double price;
  const ProductCard({super.key, required this.productName, required this.price});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(productName),
        subtitle: Text('\$${price.toStringAsFixed(2)}'),
      ),
    );
  }
}

//Content 1 Task 3
class LikeButton extends StatefulWidget {
  const LikeButton({super.key});
  @override
  State<LikeButton> createState() => _LikeButtonState();
}

class _LikeButtonState extends State<LikeButton> {
  bool _isLiked = false;
  @override
  Widget build(BuildContext context) {
    return Icon(_isLiked ? Icons.favorite : Icons.favorite_border); // Content1 Task3
  }
}

//Content 1 Task 4
class LikeButtonInteractive extends StatefulWidget {
  const LikeButtonInteractive({super.key});
  @override
  State<LikeButtonInteractive> createState() => _LikeButtonInteractiveState();
}

class _LikeButtonInteractiveState extends State<LikeButtonInteractive> {
  bool _isLiked = false;
  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(_isLiked ? Icons.favorite : Icons.favorite_border), // Content1 Task4
      onPressed: () {
        setState(() {
          _isLiked = !_isLiked;
        });
      },
    );
  }
}

//Content 1 Task 5
class UsernameForm extends StatefulWidget {
  const UsernameForm({super.key});
  @override
  State<UsernameForm> createState() => _UsernameFormState();
}

class _UsernameFormState extends State<UsernameForm> {
  String _userName = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Username Form')), // minimal wrapper
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextFormField(
              onChanged: (val) {
                setState(() {
                  _userName = val;
                });
              },
              decoration: const InputDecoration(labelText: "Enter username"),
            ),
            const SizedBox(height: 20),
            Text("Current: $_userName"), // Content1 Task5
          ],
        ),
      ),
    );
  }
}

//Content 2: setState Management
//Content 2 Task 2
class CounterPageWithDecrement extends StatefulWidget {
  const CounterPageWithDecrement({super.key});
  @override
  State<CounterPageWithDecrement> createState() =>
      _CounterPageWithDecrementState();
}

class _CounterPageWithDecrementState extends State<CounterPageWithDecrement> {
  int _counter = 0;
  void _increment() => setState(() => _counter++);
  void _decrement() => setState(() => _counter--);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Counter")), // Content2 Task2
      body: Center(child: Text("Count: $_counter", style: const TextStyle(fontSize: 24))),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(onPressed: _decrement, child: const Icon(Icons.remove)),
          const SizedBox(width: 10),
          FloatingActionButton(onPressed: _increment, child: const Icon(Icons.add)),
        ],
      ),
    );
  }
}

//Content 2 Task 3
class ToggleVisibility extends StatefulWidget {
  const ToggleVisibility({super.key});
  @override
  State<ToggleVisibility> createState() => _ToggleVisibilityState();
}

class _ToggleVisibilityState extends State<ToggleVisibility> {
  bool _isVisible = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Visibility Toggle")), // Content2 Task3
      body: Center(
        child: _isVisible ? const Text("Now you see me!", style: TextStyle(fontSize: 20)) : const SizedBox.shrink(),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() => _isVisible = !_isVisible),
        child: const Icon(Icons.visibility),
      ),
    );
  }
}

//Content 2 Task 4
class ItemListApp extends StatefulWidget {
  const ItemListApp({super.key});
  @override
  State<ItemListApp> createState() => _ItemListAppState();
}

class _ItemListAppState extends State<ItemListApp> {
  final List<String> _items = [];
  final TextEditingController _controller = TextEditingController();

  void _addItem() {
    if (_controller.text.trim().isEmpty) return;
    setState(() {
      _items.add(_controller.text.trim());
      _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Item List")), // Content2 Task4
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(controller: _controller, decoration: const InputDecoration(labelText: 'New item')),
          ),
          ElevatedButton(onPressed: _addItem, child: const Text("Add")),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              itemCount: _items.length,
              itemBuilder: (_, i) => ListTile(title: Text(_items[i])),
            ),
          )
        ],
      ),
    );
  }
}

//Content 2 Task 5
class ColorBoxApp extends StatefulWidget {
  const ColorBoxApp({super.key});
  @override
  State<ColorBoxApp> createState() => _ColorBoxAppState();
}

class _ColorBoxAppState extends State<ColorBoxApp> {
  Color _color = Colors.red;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Color Box")), // Content2 Task5
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(width: 200, height: 200, color: _color),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(onPressed: () => setState(() => _color = Colors.red), child: const Text("Red")),
              ElevatedButton(onPressed: () => setState(() => _color = Colors.green), child: const Text("Green")),
              ElevatedButton(onPressed: () => setState(() => _color = Colors.blue), child: const Text("Blue")),
            ],
          )
        ],
      ),
    );
  }
}

//Content 3: Lifting State Up
//Content 3 Task 2
class NameManager extends StatefulWidget {
  const NameManager({super.key});
  @override
  State<NameManager> createState() => _NameManagerState();
}

class _NameManagerState extends State<NameManager> {
  String _name = "Guest";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Greeting')), // Content3 Task2
      body: Center(child: Greeting(name: _name)),
    );
  }
}

class Greeting extends StatelessWidget {
  final String name;
  const Greeting({super.key, required this.name});
  @override
  Widget build(BuildContext context) => Text("Hello, $name", style: const TextStyle(fontSize: 24));
}

//Content 3 Task 3
class TemperatureConverter extends StatefulWidget {
  const TemperatureConverter({super.key});
  @override
  State<TemperatureConverter> createState() => _TemperatureConverterState();
}

class _TemperatureConverterState extends State<TemperatureConverter> {
  double _celsius = 0.0;
  void _updateTemp(String val) =>
      setState(() => _celsius = double.tryParse(val) ?? 0.0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Temperature Converter')), // Content3 Task3
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CelsiusInput(onChanged: _updateTemp),
            const SizedBox(height: 20),
            FahrenheitDisplay(celsius: _celsius),
          ],
        ),
      ),
    );
  }
}

class CelsiusInput extends StatelessWidget {
  final ValueChanged<String> onChanged;
  const CelsiusInput({super.key, required this.onChanged});
  @override
  Widget build(BuildContext context) =>
      TextField(onChanged: onChanged, decoration: const InputDecoration(labelText: "Celsius"));
}

class FahrenheitDisplay extends StatelessWidget {
  final double celsius;
  const FahrenheitDisplay({super.key, required this.celsius});
  @override
  Widget build(BuildContext context) =>
      Text("Fahrenheit: ${(celsius * 9 / 5 + 32).toStringAsFixed(1)}", style: const TextStyle(fontSize: 20));
}

//Content 3 Task 4
class SurveyApp extends StatefulWidget {
  const SurveyApp({super.key});
  @override
  State<SurveyApp> createState() => _SurveyAppState();
}

class _SurveyAppState extends State<SurveyApp> {
  double _satisfaction = 5.0;
  @override
  Widget build(BuildContext context) {
    String message = _satisfaction < 3 ? "Awful" : _satisfaction < 7 ? "Okay" : "Great!";
    return Scaffold(
      appBar: AppBar(title: const Text('Survey')), // Content3 Task4
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Slider(
            min: 0,
            max: 10,
            value: _satisfaction,
            onChanged: (val) => setState(() => _satisfaction = val),
          ),
          Text("Satisfaction: $message", style: const TextStyle(fontSize: 20)),
        ],
      ),
    );
  }
}

//Content 3 Task 5
class Grandparent extends StatefulWidget {
  const Grandparent({super.key});
  @override
  State<Grandparent> createState() => _GrandparentState();
}

class _GrandparentState extends State<Grandparent> {
  int _count = 0;
  void _increment() => setState(() => _count++);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Prop Drill Example')), // Content3 Task5
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Count: $_count", style: const TextStyle(fontSize: 24)),
          Parent(count: _count, onIncrement: _increment),
        ],
      ),
    );
  }
}

class Parent extends StatelessWidget {
  final int count;
  final VoidCallback onIncrement;
  const Parent({super.key, required this.count, required this.onIncrement});
  @override
  Widget build(BuildContext context) => Child(onIncrement: onIncrement);
}

class Child extends StatelessWidget {
  final VoidCallback onIncrement;
  const Child({super.key, required this.onIncrement});
  @override
  Widget build(BuildContext context) =>
      ElevatedButton(onPressed: onIncrement, child: const Text("Increment"));
}

// -----------------------------
// Content 4: Provider
// -----------------------------

//Content 4 Task 2
class UserModel extends ChangeNotifier {
  String _username = "Guest";
  String get username => _username;
  void setAdmin() {
    _username = "Admin";
    notifyListeners();
  }
}

class UserApp extends StatelessWidget {
  const UserApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => UserModel(),
      child: Scaffold(
        appBar: AppBar(title: const Text('User Model')), // Content4 Task2
        body: Center(
          child: Consumer<UserModel>(
            builder: (context, user, _) => Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Username: ${user.username}", style: const TextStyle(fontSize: 20)),
                const SizedBox(height: 12),
                ElevatedButton(onPressed: user.setAdmin, child: const Text("Make Admin")),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

//Content 4 Task 3
class CounterModel2 extends ChangeNotifier {
  int _count = 0;
  int get count => _count;
  void increment() {
    _count++;
    notifyListeners();
  }
  void decrement() {
    _count--;
    notifyListeners();
  }
  void reset() {
    _count = 0;
    notifyListeners();
  }
}

class CounterWithActions extends StatelessWidget {
  const CounterWithActions({super.key});
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CounterModel2(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Counter Actions')), // Content4 Task3
        body: Center(
          child: Consumer<CounterModel2>(
            builder: (context, counter, _) => Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Count: ${counter.count}", style: const TextStyle(fontSize: 24)),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(onPressed: counter.increment, child: const Text("+")),
                    const SizedBox(width: 8),
                    ElevatedButton(onPressed: counter.decrement, child: const Text("-")),
                    const SizedBox(width: 8),
                    ElevatedButton(onPressed: counter.reset, child: const Text("Reset")),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

//Content 4 Task 4
class ThemeModel extends ChangeNotifier {
  bool isDark = false;
  void toggle() {
    isDark = !isDark;
    notifyListeners();
  }
}

class ThemeApp extends StatelessWidget {
  const ThemeApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ThemeModel(),
      child: Consumer<ThemeModel>(
        builder: (context, theme, _) => MaterialApp(
          theme: theme.isDark ? ThemeData.dark() : ThemeData.light(),
          home: Scaffold(
            appBar: AppBar(title: const Text("Theme Switcher")), // Content4 Task4
            body: Center(
              child: Switch(
                value: theme.isDark,
                onChanged: (_) => theme.toggle(),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

//Content 4 Task 5
class TodoListModel extends ChangeNotifier {
  final List<String> _tasks = [];
  List<String> get tasks => _tasks;

  void addTask(String task) {
    if (task.trim().isEmpty) return;
    _tasks.add(task);
    notifyListeners();
  }

  void removeTask(int index) {
    _tasks.removeAt(index);
    notifyListeners();
  }
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});
  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController();
    return ChangeNotifierProvider(
      create: (_) => TodoListModel(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Todo')), // Content4 Task5
        body: Consumer<TodoListModel>(
          builder: (context, todo, _) => Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(controller: controller, decoration: const InputDecoration(labelText: 'Task')),
              ),
              ElevatedButton(
                onPressed: () {
                  todo.addTask(controller.text);
                  controller.clear();
                },
                child: const Text("Add Task"),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: ListView.builder(
                  itemCount: todo.tasks.length,
                  itemBuilder: (context, i) => ListTile(
                    title: Text(todo.tasks[i]),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => todo.removeTask(i),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

//Content 5: Practical Scenarios
//Content 5 Task 2
class FavoriteModel extends ChangeNotifier {
  bool isFavorite = false;
  void toggle() {
    isFavorite = !isFavorite;
    notifyListeners();
  }
}

class FavoriteApp extends StatelessWidget {
  const FavoriteApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => FavoriteModel(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Favorite')), // Content5 Task2
        body: Center(
          child: Consumer<FavoriteModel>(
            builder: (context, fav, _) => IconButton(
              icon: Icon(fav.isFavorite ? Icons.favorite : Icons.favorite_border),
              onPressed: fav.toggle,
            ),
          ),
        ),
      ),
    );
  }
}

//Content 5 Task 3
class CartModel extends ChangeNotifier {
  final List<String> items = [];
  void add(String item) {
    items.add(item);
    notifyListeners();
  }
}

class ProductScreen extends StatelessWidget {
  final List<String> products = ["Apple", "Banana", "Orange"];
  ProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CartModel(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Products"),
          actions: [
            Builder(builder: (context) {
              return IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CartScreen()),
                ),
              );
            })
          ],
        ),
        body: Consumer<CartModel>(
          builder: (context, cart, _) => ListView.builder(
            itemCount: products.length,
            itemBuilder: (_, i) => ListTile(
              title: Text(products[i]),
              trailing: ElevatedButton(
                onPressed: () => cart.add(products[i]),
                child: const Text("Add to Cart"),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cart")), // Content5 Task3
      body: Consumer<CartModel>(
        builder: (context, cart, _) => ListView(
          children: cart.items.map((e) => ListTile(title: Text(e))).toList(),
        ),
      ),
    );
  }
}

//Content 5 Task 4
class AsyncModel extends ChangeNotifier {
  bool isLoading = false;
  String data = "";
  Future fetchData() async {
    isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 2));
    data = "Fetched User Data!";
    isLoading = false;
    notifyListeners();
  }
}

class AsyncApp extends StatelessWidget {
  const AsyncApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AsyncModel(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Async Example')), // Content5 Task4
        body: Consumer<AsyncModel>(
          builder: (context, model, _) => Center(
            child: model.isLoading
                ? const CircularProgressIndicator()
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(model.data, style: const TextStyle(fontSize: 18)),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: model.fetchData,
                        child: const Text("Fetch"),
                      )
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

//Content 5 Task 5
class SettingsModel extends ChangeNotifier {
  bool notificationsEnabled = true;
  double volumeLevel = 0.5;

  void toggleNotifications(bool val) {
    notificationsEnabled = val;
    notifyListeners();
  }

  void setVolume(double val) {
    volumeLevel = val;
    notifyListeners();
  }
}

class SettingsApp extends StatelessWidget {
  const SettingsApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SettingsModel(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Settings')), // Content5 Task5
        body: Consumer<SettingsModel>(
          builder: (context, settings, _) => Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Row(
                  children: [
                    const Text('Notifications', style: TextStyle(fontSize: 18)),
                    const Spacer(),
                    Switch(
                      value: settings.notificationsEnabled,
                      onChanged: settings.toggleNotifications,
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Volume: ${(settings.volumeLevel * 100).toInt()}%', style: const TextStyle(fontSize: 18)),
                    Slider(
                      min: 0,
                      max: 1,
                      value: settings.volumeLevel,
                      onChanged: settings.setVolume,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
