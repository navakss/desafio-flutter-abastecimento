import 'package:flutter/material.dart';
import 'abastecimento.dart';

class Splash extends StatelessWidget {
  final bool temaEscuro;
  final VoidCallback trocarTema;

  const Splash({super.key, required this.temaEscuro, required this.trocarTema});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.local_gas_station, size: 100),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Tema escuro'),
                Switch(value: temaEscuro, onChanged: (_) => trocarTema()),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AbastecimentoPage()),
                );
              },
              child: const Text('Entrar'),
            ),
          ],
        ),
      ),
    );
  }
}
