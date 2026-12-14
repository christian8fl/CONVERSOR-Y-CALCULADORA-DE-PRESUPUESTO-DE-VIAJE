import 'package:material_ui/material_ui.dart';

class TripBudgetScreen extends StatefulWidget {
  const TripBudgetScreen({super.key});

  @override
  State<TripBudgetScreen> createState() => _TripBudgetScreenState();
}

class _TripBudgetScreenState extends State<TripBudgetScreen> {
  final TextEditingController _hospedajeController = TextEditingController();
  final TextEditingController _alimentacionController = TextEditingController();

  String _resultado = '';
  String _mensajeError = '';

  @override
  void dispose() {
    _hospedajeController.dispose();
    _alimentacionController.dispose();
    super.dispose();
  }

  void _calcularPresupuesto({required int dias}) {
    final String hospedajeTexto =
        _hospedajeController.text.trim().replaceAll(',', '.');
    final String alimentacionTexto =
        _alimentacionController.text.trim().replaceAll(',', '.');

    if (hospedajeTexto.isEmpty || alimentacionTexto.isEmpty) {
      setState(() {
        _mensajeError =
            'Debes ingresar el costo diario de hospedaje y de alimentación.';
        _resultado = '';
      });
      return;
    }

    final double? hospedaje = double.tryParse(hospedajeTexto);
    final double? alimentacion = double.tryParse(alimentacionTexto);

    if (hospedaje == null || alimentacion == null) {
      setState(() {
        _mensajeError =
            'Ingresa valores numéricos válidos (ejemplo: 25.50).';
        _resultado = '';
      });
      return;
    }

    if (hospedaje < 0 || alimentacion < 0) {
      setState(() {
        _mensajeError = 'Los costos diarios no pueden ser negativos.';
        _resultado = '';
      });
      return;
    }

    final double totalDiario = hospedaje + alimentacion;
    final double totalFinal = totalDiario * dias;
    final String etiquetaPeriodo = dias == 1 ? '1 día' : '7 días (semana)';

    setState(() {
      _mensajeError = '';
      _resultado =
          'Total estimado ($etiquetaPeriodo): \$${totalFinal.toStringAsFixed(2)}';
    });
  }

  void _limpiar() {
    setState(() {
      _hospedajeController.clear();
      _alimentacionController.clear();
      _resultado = '';
      _mensajeError = '';
    });
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorScheme.inversePrimary,
        title: const Text('Presupuesto de Viaje'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: _hospedajeController,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                    labelText: 'Costo diario de hospedaje',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: _alimentacionController,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                    labelText: 'Costo diario de alimentación',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 15),
                ElevatedButton(
                  onPressed: () => _calcularPresupuesto(dias: 1),
                  child: const Text('Calcular 1 día'),
                ),
                const SizedBox(height: 15),
                ElevatedButton(
                  onPressed: () => _calcularPresupuesto(dias: 7),
                  child: const Text('Calcular semana (7 días)'),
                ),
                const SizedBox(height: 15),
                ElevatedButton(
                  onPressed: _limpiar,
                  child: const Text('Limpiar'),
                ),
                const SizedBox(height: 15),
                if (_mensajeError.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: colorScheme.errorContainer,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      _mensajeError,
                      style: TextStyle(
                        color: colorScheme.onErrorContainer,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                if (_resultado.isNotEmpty)
                  Container(
                    margin: const EdgeInsets.only(top: 10),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      _resultado,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: colorScheme.onPrimaryContainer,
                      ),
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