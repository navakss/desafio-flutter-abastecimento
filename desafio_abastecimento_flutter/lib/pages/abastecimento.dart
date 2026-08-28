import 'package:flutter/material.dart';

class Abastecimento {
  String data;
  String combustivel;
  double litros;
  double valor;
  double km;

  Abastecimento({
    required this.data,
    required this.combustivel,
    required this.litros,
    required this.valor,
    required this.km,
  });
}

class AbastecimentoPage extends StatefulWidget {
  const AbastecimentoPage({super.key});

  @override
  State<AbastecimentoPage> createState() => _AbastecimentoPageState();
}

class _AbastecimentoPageState extends State<AbastecimentoPage> {
  final List<Abastecimento> lista = [];

  double precoMedio() {
    if (lista.isEmpty) return 0;

    double litros = 0;
    double valor = 0;

    for (final item in lista) {
      litros += item.litros;
      valor += item.valor;
    }

    return litros == 0 ? 0 : valor / litros;
  }

  double consumoMedio() {
    if (lista.length < 2) return 0;

    double total = 0;
    int quantidade = 0;

    for (int i = 1; i < lista.length; i++) {
      final distancia = lista[i].km - lista[i - 1].km;

      if (distancia > 0 && lista[i].litros > 0) {
        total += distancia / lista[i].litros;
        quantidade++;
      }
    }

    return quantidade == 0 ? 0 : total / quantidade;
  }

  Future<void> adicionar({int? index}) async {
    final item = index == null ? null : lista[index];

    final litros = TextEditingController(text: item?.litros.toString() ?? '');
    final valor = TextEditingController(text: item?.valor.toString() ?? '');
    final km = TextEditingController(text: item?.km.toString() ?? '');

    DateTime? data = item == null ? null : _lerData(item.data);
    String combustivel = item?.combustivel ?? 'Gasolina';

    await showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return AlertDialog(
              title: Text(
                index == null ? 'Novo abastecimento' : 'Editar abastecimento',
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.calendar_today),
                      title: Text(
                        data == null ? 'Selecionar data' : _formatarData(data!),
                      ),
                      onTap: () async {
                        final escolhida = await showDatePicker(
                          context: context,
                          initialDate: data ?? DateTime.now(),
                          firstDate: DateTime(2000),
                          lastDate: DateTime(2100),
                        );

                        if (escolhida != null) {
                          setModalState(() {
                            data = escolhida;
                          });
                        }
                      },
                    ),
                    DropdownButtonFormField<String>(
                      value: combustivel,
                      decoration: const InputDecoration(
                        labelText: 'Combustível',
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: 'Gasolina',
                          child: Text('Gasolina'),
                        ),
                        DropdownMenuItem(
                          value: 'Etanol',
                          child: Text('Etanol'),
                        ),
                        DropdownMenuItem(
                          value: 'Diesel',
                          child: Text('Diesel'),
                        ),
                        DropdownMenuItem(value: 'GNV', child: Text('GNV')),
                      ],
                      onChanged: (value) {
                        if (value != null) {
                          setModalState(() {
                            combustivel = value;
                          });
                        }
                      },
                    ),
                    TextField(
                      controller: litros,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: const InputDecoration(labelText: 'Litros'),
                    ),
                    TextField(
                      controller: valor,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: const InputDecoration(
                        labelText: 'Valor pago',
                        prefixText: 'R\$ ',
                      ),
                    ),
                    TextField(
                      controller: km,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Quilometragem',
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancelar'),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (data == null) return;

                    final novo = Abastecimento(
                      data: _formatarData(data!),
                      combustivel: combustivel,
                      litros:
                          double.tryParse(litros.text.replaceAll(',', '.')) ??
                          0,
                      valor:
                          double.tryParse(valor.text.replaceAll(',', '.')) ?? 0,
                      km: double.tryParse(km.text) ?? 0,
                    );

                    if (novo.litros <= 0 || novo.valor < 0 || novo.km < 0) {
                      return;
                    }

                    setState(() {
                      if (index == null) {
                        lista.add(novo);
                      } else {
                        lista[index] = novo;
                      }
                    });

                    Navigator.pop(context);
                  },
                  child: const Text('Salvar'),
                ),
              ],
            );
          },
        );
      },
    );

    litros.dispose();
    valor.dispose();
    km.dispose();
  }

  DateTime _lerData(String data) {
    final partes = data.split('/');
    return DateTime(
      int.parse(partes[2]),
      int.parse(partes[1]),
      int.parse(partes[0]),
    );
  }

  String _formatarData(DateTime data) {
    return '${data.day.toString().padLeft(2, '0')}/'
        '${data.month.toString().padLeft(2, '0')}/'
        '${data.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Abastecimentos',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.add), onPressed: () => adicionar()),
        ],
      ),
      body: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        const Text('Preço médio/L'),
                        Text(
                          'R\$ ${precoMedio().toStringAsFixed(2)}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        const Text('Consumo médio'),
                        Text(
                          '${consumoMedio().toStringAsFixed(2)} km/L',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: lista.isEmpty
                ? const Center(child: Text('Nenhum abastecimento cadastrado'))
                : ListView.builder(
                    itemCount: lista.length,
                    itemBuilder: (context, index) {
                      final item = lista[index];

                      return ListTile(
                        onTap: () => adicionar(index: index),
                        title: Text(
                          item.combustivel,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          '${item.data} • ${item.litros} L • '
                          'R\$ ${item.valor.toStringAsFixed(2)} • '
                          '${item.km} km',
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () {
                            setState(() {
                              lista.removeAt(index);
                            });
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
