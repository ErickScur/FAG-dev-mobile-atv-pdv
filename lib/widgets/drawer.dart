import 'package:flutter/material.dart';
import 'package:pdv/screens/register_product.dart';

class CustomDrawer extends StatefulWidget {
  const CustomDrawer({super.key});

  @override
  State<CustomDrawer> createState() {
    return _CustomDrawerState();
  }
}

class _CustomDrawerState extends State<CustomDrawer> {
  void _navigateToRegisterProduct() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => RegisterProduct()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        const DrawerHeader(child: CircleAvatar(backgroundColor: Colors.grey)),
        ListTile(
          title: const Text('Cadastrar novo produto'),
          selected: false,
          onTap: () {
            _navigateToRegisterProduct();
          },
        ),
        ListTile(title: const Text('Sair')),
      ],
    );
  }
}
