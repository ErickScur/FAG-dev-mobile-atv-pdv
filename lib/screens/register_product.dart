import 'package:flutter/material.dart';
import 'package:pdv/models/product.dart';
import 'package:pdv/widgets/drawer.dart';
import 'package:pdv/globals.dart' as globals;
import 'package:uuid/uuid.dart';

class RegisterProduct extends StatefulWidget {
  const RegisterProduct({super.key});

  @override
  State<RegisterProduct> createState() => _RegisterProductState();
}

class _RegisterProductState extends State<RegisterProduct> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  String? _name;
  String? _description;
  String? _imageUrl;
  double? _value;

  void _handleFormSubmit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      var id = Uuid().v4();
      var product = Product(
        id: id,
        name: _name!,
        description: _description!,
        imageUrl: _imageUrl!,
        value: _value!,
      );
      final updatedProducts = Map<String, Product>.from(globals.products.value);
      updatedProducts[id] = product;
      globals.products.value = updatedProducts;
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey,
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
          },
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Padding(
              padding: EdgeInsetsGeometry.all(30),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      key: Key("name"),
                      decoration: InputDecoration(
                        labelText: "Nome",
                        border: OutlineInputBorder(),
                        fillColor: Colors.grey,
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Nome é obrigatório';
                        }
                        return null;
                      },
                      onSaved: (newValue) {
                        _name = newValue;
                      },
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      key: Key("value"),
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: "Valor",
                        border: OutlineInputBorder(),
                        fillColor: Colors.grey,
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Valor é obrigatório';
                        }
                        if (double.tryParse(value) == null) {
                          return 'Digite um valor válido';
                        }
                        if (double.parse(value) <= 0) {
                          return 'Valor deve ser maior que zero';
                        }
                        return null;
                      },
                      onSaved: (newValue) {
                        _value = double.tryParse(newValue!);
                      },
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      key: Key("url"),
                      decoration: InputDecoration(
                        labelText: "URL Imagem",
                        border: OutlineInputBorder(),
                        fillColor: Colors.grey,
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'URL da imagem é obrigatória';
                        }
                        if (!Uri.tryParse(value)!.hasAbsolutePath) {
                          return 'Digite uma URL válida';
                        }
                        return null;
                      },
                      onSaved: (newValue) {
                        _imageUrl = newValue;
                      },
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      key: Key("description"),
                      keyboardType: TextInputType.multiline,
                      minLines: 7,
                      maxLines: 7,
                      decoration: InputDecoration(
                        labelText: "Descrição",
                        border: OutlineInputBorder(),
                        fillColor: Colors.grey,
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Descrição é obrigatória';
                        }
                        return null;
                      },
                      onSaved: (newValue) {
                        _description = newValue;
                      },
                    ),
                    SizedBox(height: 30),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextButton(
                          onPressed: _handleFormSubmit,
                          style: TextButton.styleFrom(
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 10,
                            ),
                            textStyle: TextStyle(fontSize: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(12),
                            ),
                          ),
                          child: const Text("Confirmar"),
                        ),
                        SizedBox(width: 20),
                        TextButton(
                          onPressed: () => {Navigator.pop(context)},
                          style: TextButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.red,
                            side: BorderSide(color: Colors.red, width: 2),
                            padding: EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 10,
                            ),
                            textStyle: TextStyle(fontSize: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(12),
                            ),
                          ),
                          child: const Text("Cancelar"),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      drawer: Drawer(child: CustomDrawer()),
    );
  }
}
