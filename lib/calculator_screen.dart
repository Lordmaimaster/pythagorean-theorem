import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'theme.dart';

enum CalcMode { hypotenuse, leg }

/// Root screen: a top tab bar switching between "hypotenuse" mode
/// (a & b known, solve for c) and "leg" mode (c & one leg known,
/// solve for the other leg).
class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Triangle Calculator'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Find Hypotenuse'),
              Tab(text: 'Find a Side'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _CalculatorForm(mode: CalcMode.hypotenuse),
            _CalculatorForm(mode: CalcMode.leg),
          ],
        ),
      ),
    );
  }
}

class _CalculatorForm extends StatefulWidget {
  final CalcMode mode;
  const _CalculatorForm({required this.mode});

  @override
  State<_CalculatorForm> createState() => _CalculatorFormState();
}

class _CalculatorFormState extends State<_CalculatorForm> {
  final _controllerA = TextEditingController();
  final _controllerB = TextEditingController();

  String _resultText = '—'; // em dash placeholder
  String _errorText = '';

  @override
  void initState() {
    super.initState();
    _controllerA.addListener(_recalculate);
    _controllerB.addListener(_recalculate);
  }

  @override
  void dispose() {
    _controllerA.dispose();
    _controllerB.dispose();
    super.dispose();
  }

  void _recalculate() {
    final double? a = double.tryParse(_controllerA.text);
    final double? b = double.tryParse(_controllerB.text);

    if (a == null || b == null || a <= 0 || b <= 0) {
      setState(() {
        _resultText = '—';
        _errorText = '';
      });
      return;
    }

    if (widget.mode == CalcMode.hypotenuse) {
      final double c = math.sqrt(a * a + b * b);
      setState(() {
        _resultText = c.toStringAsFixed(2);
        _errorText = '';
      });
    } else {
      // a = hypotenuse (c), b = the known leg. The hypotenuse must be
      // the longest side, otherwise there is no valid triangle.
      if (b >= a) {
        setState(() {
          _resultText = '—';
          _errorText = 'The hypotenuse must be longer than the known side.';
        });
        return;
      }
      final double leg = math.sqrt(a * a - b * b);
      setState(() {
        _resultText = leg.toStringAsFixed(2);
        _errorText = '';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isHypotenuseMode = widget.mode == CalcMode.hypotenuse;

    final String labelA = isHypotenuseMode ? 'Side a' : 'Hypotenuse (c)';
    final String labelB = isHypotenuseMode ? 'Side b' : 'Known side (a)';
    final String resultLabel = isHypotenuseMode ? 'Hypotenuse (c)' : 'Missing side (b)';
    final String formula =
        isHypotenuseMode ? 'a² + b² = c²' : 'b = √(c² − a²)';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            formula,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w700, color: AppColors.primary),
          ),
          const SizedBox(height: 32),
          _NumberField(label: labelA, controller: _controllerA),
          const SizedBox(height: 24),
          _NumberField(label: labelB, controller: _controllerB),
          const SizedBox(height: 28),
          if (_errorText.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Text(
                _errorText,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.error),
              ),
            ),
          _ResultBox(label: resultLabel, value: _resultText),
        ],
      ),
    );
  }
}

class _NumberField extends StatelessWidget {
  final String label;
  final TextEditingController controller;

  const _NumberField({required this.label, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))],
          style: const TextStyle(fontSize: 26),
          decoration: const InputDecoration(hintText: 'Enter a number'),
        ),
      ],
    );
  }
}

class _ResultBox extends StatelessWidget {
  final String label;
  final String value;

  const _ResultBox({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.resultBackground,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.primary, width: 2),
      ),
      child: Column(
        children: [
          Text(label, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w800, color: AppColors.primary),
          ),
        ],
      ),
    );
  }
}
