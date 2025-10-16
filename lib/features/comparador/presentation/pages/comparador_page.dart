import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../state/comparador_cubit.dart';
import '../widgets/input_field.dart';
import '../widgets/result_display.dart';

class ComparadorPage extends StatefulWidget {
  const ComparadorPage({super.key});

  @override
  State<ComparadorPage> createState() => _ComparadorPageState();
}

class _ComparadorPageState extends State<ComparadorPage> {
  late final TextEditingController _controllerA;
  late final TextEditingController _controllerB;
  late final TextEditingController _controllerC;

  @override
  void initState() {
    super.initState();
    _controllerA = TextEditingController();
    _controllerB = TextEditingController();
    _controllerC = TextEditingController();
  }

  @override
  void dispose() {
    _controllerA.dispose();
    _controllerB.dispose();
    _controllerC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ComparadorCubit(),
      child: Builder(builder: (context) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Comparador de Números'),
            backgroundColor: Theme.of(context).colorScheme.primary,
            foregroundColor: Theme.of(context).colorScheme.onPrimary,
          ),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                BlocBuilder<ComparadorCubit, ComparadorState>(
                  builder: (context, state) {
                    return ResultDisplay(mayor: state.mayor);
                  },
                ),
                const SizedBox(height: 40),
                InputField(
                  label: 'Primer Número',
                  controller: _controllerA,
                ),
                const SizedBox(height: 16),
                InputField(
                  label: 'Segundo Número',
                  controller: _controllerB,
                ),
                const SizedBox(height: 16),
                InputField(
                  label: 'Tercer Número',
                  controller: _controllerC,
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: () {
                    final a = int.tryParse(_controllerA.text);
                    final b = int.tryParse(_controllerB.text);
                    final c = int.tryParse(_controllerC.text);
                    context.read<ComparadorCubit>().actualizar(a, b, c);
                  },
                  child: const Text('Comparar'),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}