import 'package:material_ui/material_ui.dart';
import 'package:uniqlo_app/Model/product.dart';

void main() {
  runApp(const UniqloApp());
}

class UniqloApp extends StatelessWidget {
  const UniqloApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        appBarTheme: const AppBarTheme(
          centerTitle: true,
        ),
      ),
      home: const MyHomePage(title: 'UNIQLO'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: SafeArea(
        child: ListView.builder(
          itemBuilder: (BuildContext context, int index) {
            return buildProductCard(Product.samples[index]);
          },
          itemCount: Product.samples.length,
        ),
      ),
    );
  }

  Widget buildProductCard(Product product) {
    return Card(
      child: Column(
        children: <Widget>[
          Image(image: AssetImage(product.imageUrl)),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: <Widget>[
                Text(product.imgLabel),
                Text(product.price),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
