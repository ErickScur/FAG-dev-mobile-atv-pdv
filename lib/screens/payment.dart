import 'package:flutter/material.dart';
import 'package:pdv/globals.dart' as globals;

class PaymentScreen extends StatefulWidget {
  final double total;

  const PaymentScreen({super.key, required this.total});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String? selectedPaymentMethod;

  void _selectPaymentMethod(String method) {
    setState(() {
      selectedPaymentMethod = method;
    });
  }

  void _processPayment() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Compra realizada com sucesso!'),
          content: Text(
            'Pagamento de R\$ ${widget.total.toStringAsFixed(2).replaceAll('.', ',')} realizado via $selectedPaymentMethod.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                globals.cart.value = {};
                Navigator.of(context).pop();
                Navigator.of(context).pop();
                Navigator.of(context).pop();
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey,
        title: const Text('Pagamento'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: Column(
                children: [
                  Text(
                    'Total: R\$ ${widget.total.toStringAsFixed(2).replaceAll('.', ',')}',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 30),
                  Column(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                selectedPaymentMethod == 'Cartão Débito'
                                ? Colors.green
                                : Colors.grey[300],
                          ),
                          onPressed: () =>
                              _selectPaymentMethod('Cartão Débito'),
                          child: Text(
                            'Cartão Débito',
                            style: TextStyle(
                              color: selectedPaymentMethod == 'Cartão Débito'
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                selectedPaymentMethod == 'Cartão Crédito'
                                ? Colors.green
                                : Colors.grey[300],
                          ),
                          onPressed: () =>
                              _selectPaymentMethod('Cartão Crédito'),
                          child: Text(
                            'Cartão Crédito',
                            style: TextStyle(
                              color: selectedPaymentMethod == 'Cartão Crédito'
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: selectedPaymentMethod == 'PIX'
                                ? Colors.green
                                : Colors.grey[300],
                          ),
                          onPressed: () => _selectPaymentMethod('PIX'),
                          child: Text(
                            'PIX',
                            style: TextStyle(
                              color: selectedPaymentMethod == 'PIX'
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: selectedPaymentMethod == 'Dinheiro'
                                ? Colors.green
                                : Colors.grey[300],
                          ),
                          onPressed: () => _selectPaymentMethod('Dinheiro'),
                          child: Text(
                            'Dinheiro',
                            style: TextStyle(
                              color: selectedPaymentMethod == 'Dinheiro'
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: selectedPaymentMethod != null
                      ? Colors.green
                      : Colors.grey[300],
                ),
                onPressed: selectedPaymentMethod != null
                    ? _processPayment
                    : null,
                child: Text(
                  'Pagar',
                  style: TextStyle(
                    color: selectedPaymentMethod != null
                        ? Colors.white
                        : Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
