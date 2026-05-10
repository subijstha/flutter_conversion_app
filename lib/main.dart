import 'package:flutter/material.dart';

void main() {
  runApp(const ConversionApp());
}

class ConversionApp extends StatelessWidget {
  const ConversionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Metric and Imperial Converter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const ConversionHomePage(),
    );
  }
}

class ConversionHomePage extends StatefulWidget {
  const ConversionHomePage({super.key});

  @override
  State<ConversionHomePage> createState() => _ConversionHomePageState();
}

class _ConversionHomePageState extends State<ConversionHomePage> {
  final TextEditingController _valueController = TextEditingController();

  String _selectedConversion = 'Miles to Kilometers';
  String _result = '';

  final List<String> _conversionTypes = [
    'Miles to Kilometers',
    'Kilometers to Miles',
    'Pounds to Kilograms',
    'Kilograms to Pounds',
    'Feet to Meters',
    'Meters to Feet',
  ];

  void _convertValue() {
    final double? inputValue = double.tryParse(_valueController.text);

    if (inputValue == null) {
      setState(() {
        _result = 'Please enter a valid number.';
      });
      return;
    }

    double convertedValue;
    String unit;

    switch (_selectedConversion) {
      case 'Miles to Kilometers':
        convertedValue = inputValue * 1.60934;
        unit = 'km';
        break;
      case 'Kilometers to Miles':
        convertedValue = inputValue / 1.60934;
        unit = 'miles';
        break;
      case 'Pounds to Kilograms':
        convertedValue = inputValue * 0.453592;
        unit = 'kg';
        break;
      case 'Kilograms to Pounds':
        convertedValue = inputValue / 0.453592;
        unit = 'lbs';
        break;
      case 'Feet to Meters':
        convertedValue = inputValue * 0.3048;
        unit = 'm';
        break;
      case 'Meters to Feet':
        convertedValue = inputValue / 0.3048;
        unit = 'ft';
        break;
      default:
        convertedValue = inputValue;
        unit = '';
    }

    setState(() {
      _result = 'Result: ${convertedValue.toStringAsFixed(2)} $unit';
    });
  }

  void _clearFields() {
    setState(() {
      _valueController.clear();
      _result = '';
      _selectedConversion = 'Miles to Kilometers';
    });
  }

  @override
  void dispose() {
    _valueController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FB),
      appBar: AppBar(
        title: const Text('Metric & Imperial Converter'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Card(
          elevation: 6,
          margin: const EdgeInsets.all(20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.swap_horiz,
                  size: 60,
                  color: Colors.blue,
                ),
                const SizedBox(height: 12),
                const Text(
                  'Unit Conversion App',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(height: 20),

                TextField(
                  controller: _valueController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Enter value',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    prefixIcon: const Icon(Icons.calculate),
                  ),
                ),

                const SizedBox(height: 18),

                DropdownButtonFormField<String>(
                  value: _selectedConversion,
                  items: _conversionTypes.map((String conversion) {
                    return DropdownMenuItem<String>(
                      value: conversion,
                      child: Text(conversion),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      _selectedConversion = newValue!;
                      _result = '';
                    });
                  },
                  decoration: InputDecoration(
                    labelText: 'Select conversion',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    prefixIcon: const Icon(Icons.straighten),
                  ),
                ),

                const SizedBox(height: 22),

                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _convertValue,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: const Text('Convert'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _clearFields,
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: const Text('Clear'),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 22),

                Text(
                  _result,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}