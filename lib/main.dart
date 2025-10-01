import 'package:flutter/material.dart';

void main() {
  runApp(const IMCApp());
}

class IMCApp extends StatelessWidget {
  const IMCApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculadora de IMC',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        textTheme: const TextTheme(
          titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
          bodyMedium: TextStyle(fontSize: 16),
        ),
        inputDecorationTheme: const InputDecorationTheme(
          filled: true,
          fillColor: Color(0xFFF7F9FA),
          border: OutlineInputBorder(),
          contentPadding: EdgeInsets.symmetric(vertical: 14, horizontal: 12),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            minimumSize: const Size.fromHeight(48),
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(12)),
            ),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(48),
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(12)),
            ),
          ),
        ),
        cardTheme: const CardThemeData(
          elevation: 3,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _formKey = GlobalKey<FormState>();
  final _pesoController = TextEditingController();
  final _alturaController = TextEditingController();

  String? _resultado;
  String? _classificacao;

  @override
  void dispose() {
    _pesoController.dispose();
    _alturaController.dispose();
    super.dispose();
  }

  void _calcular() {
    if (!_formKey.currentState!.validate()) return;

    try {
      final peso = _parseDouble(_pesoController.text);
      final altura = _parseDouble(_alturaController.text);

      final imc = calcularIMC(peso, altura);
      final classe = classificarIMC(imc);

      setState(() {
        _resultado = imc.toStringAsFixed(2);
        _classificacao = classe;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro: ${e.toString()}')),
      );
    }
  }

  double _parseDouble(String value) {
    final normalized = value.trim().replaceAll(',', '.');
    return double.parse(normalized);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora de IMC'),
        centerTitle: true,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 640),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.monitor_weight, color: scheme.primary),
                                const SizedBox(width: 8),
                                Text('Dados', style: Theme.of(context).textTheme.titleLarge),
                              ],
                            ),
                            const SizedBox(height: 12),
                            const Text('Informe seu peso e altura (em metros).'),
                            const SizedBox(height: 16),
                            Form(
                              key: _formKey,
                              child: Column(
                                children: [
                                  TextFormField(
                                    controller: _pesoController,
                                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                    decoration: const InputDecoration(
                                      labelText: 'Peso',
                                      hintText: 'Ex.: 72,5',
                                      prefixIcon: Icon(Icons.scale),
                                      suffixText: 'kg',
                                    ),
                                    validator: (value) {
                                      if (value == null || value.trim().isEmpty) {
                                        return 'Informe o peso';
                                      }
                                      final v = double.tryParse(value.trim().replaceAll(',', '.'));
                                      if (v == null) return 'Peso inválido';
                                      if (v <= 0) return 'Peso deve ser maior que 0';
                                      if (v > 500) return 'Peso fora de faixa razoável';
                                      return null;
                                    },
                                  ),
                                  const SizedBox(height: 12),
                                  TextFormField(
                                    controller: _alturaController,
                                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                    decoration: const InputDecoration(
                                      labelText: 'Altura',
                                      hintText: 'Ex.: 1,75',
                                      prefixIcon: Icon(Icons.height),
                                      suffixText: 'm',
                                    ),
                                    validator: (value) {
                                      if (value == null || value.trim().isEmpty) {
                                        return 'Informe a altura';
                                      }
                                      final v = double.tryParse(value.trim().replaceAll(',', '.'));
                                      if (v == null) return 'Altura inválida';
                                      if (v <= 0) return 'Altura deve ser maior que 0';
                                      if (v < 0.5 || v > 2.8) return 'Altura fora de faixa razoável';
                                      return null;
                                    },
                                  ),
                                  const SizedBox(height: 20),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: ElevatedButton.icon(
                                          icon: const Icon(Icons.calculate),
                                          label: const Text('Calcular IMC'),
                                          onPressed: _calcular,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: OutlinedButton.icon(
                                          icon: const Icon(Icons.refresh),
                                          label: const Text('Limpar'),
                                          onPressed: () {
                                            setState(() {
                                              _pesoController.clear();
                                              _alturaController.clear();
                                              _resultado = null;
                                              _classificacao = null;
                                            });
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    if (_resultado != null && _classificacao != null)
                      _ResultSection(
                        resultado: _resultado!,
                        classificacao: _classificacao!,
                      ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ResultSection extends StatelessWidget {
  final String resultado;
  final String classificacao;
  const _ResultSection({required this.resultado, required this.classificacao});

  Color _classColor(BuildContext context) {
    switch (classificacao) {
      case 'Abaixo do peso':
        return Colors.blueGrey;
      case 'Normal':
        return Colors.green;
      case 'Sobrepeso':
        return Colors.orange;
      default:
        return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.insights, color: scheme.primary),
                const SizedBox(width: 8),
                Text('Resultado', style: Theme.of(context).textTheme.titleLarge),
              ],
            ),
            const SizedBox(height: 12),
            Text('Seu IMC: $resultado',
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                Chip(
                  label: Text('Classificação: $classificacao'),
                  backgroundColor: _classColor(context).withOpacity(0.15),
                  side: BorderSide(color: _classColor(context)),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              'IMC é apenas um indicador. Consulte um profissional para avaliação completa.',
            ),
          ],
        ),
      ),
    );
  }
}
// Funções principais do exercício
double calcularIMC(double peso, double altura) {
  if (peso <= 0 || altura <= 0) {
    throw ArgumentError('Valores inválidos: peso e altura devem ser > 0');
  }
  final imc = peso / (altura * altura);
  return imc; // Formatação é feita na UI (toStringAsFixed)
}

String classificarIMC(double imc) {
  if (imc < 18.5) return 'Abaixo do peso';
  if (imc < 25) return 'Normal';
  if (imc < 30) return 'Sobrepeso';
  return 'Obesidade';
}