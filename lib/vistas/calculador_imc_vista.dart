import 'package:flutter/material.dart';

class CalculadorImcVista extends StatefulWidget {
  const CalculadorImcVista({super.key});

  @override
  State<CalculadorImcVista> createState() => _CalculadorImcVistaState();
}

class _CalculadorImcVistaState extends State<CalculadorImcVista> {
  final _txtPeso = TextEditingController();
  final _txtAltura = TextEditingController();

  String _imcResultado = "";
  String _categoria = "";

  void _calcularIMC() {
    final pesoTexto = _txtPeso.text.trim();
    final alturaTexto = _txtAltura.text.trim();

    if (pesoTexto.isEmpty || alturaTexto.isEmpty) {
      setState(() {
        _imcResultado = "";
        _categoria = "Ingrese peso y altura.";
      });
      return;
    }

    final peso = double.tryParse(pesoTexto);
    final altura = double.tryParse(alturaTexto);

    if (peso == null || altura == null || peso <= 0 || altura <= 0) {
      setState(() {
        _imcResultado = "";
        _categoria = "Ingrese valores numéricos válidos (valor numérico positivo).";
      });
      return;
    }

    final imc = peso / (altura * altura);
    String categoria;

    if (imc < 18.5) {
      categoria = "Bajo peso";
    } else if (imc >= 18.5 && imc <= 24.9) {
      categoria = "Peso normal";
    } else if (imc >= 25.0 && imc <= 29.9) {
      categoria = "Sobrepeso";
    } else {
      categoria = "Obesidad";
    }

    setState(() {
      _imcResultado = imc.toStringAsFixed(2);
      _categoria = categoria;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Calculadora de IMC"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              "Ingresa tu peso y altura para calcular tu IMC.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _txtPeso,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: "Peso (kg)",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _txtAltura,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: "Altura (m)",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _calcularIMC,
              child: const Text("Calcular IMC"),
            ),
            const SizedBox(height: 24),
            if (_imcResultado.isNotEmpty)
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "Tu IMC es: $_imcResultado",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Categoría: $_categoria",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              )
            else if (_categoria.isNotEmpty)
              Text(
                _categoria,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
