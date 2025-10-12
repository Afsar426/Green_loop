//import 'package:provider/provider.dart';

// List of providers for MultiProvider. Leave empty if you have no providers yet.
//final appProviders = <ChangeNotifierProvider<dynamic>>[];
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import '../../providers/theme_provider.dart'; // Import your provider

// List of providers for MultiProvider
final List<SingleChildWidget> appProviders = [
  ChangeNotifierProvider(create: (_) => ThemeProvider()),
  // You can add more providers here in the future
];