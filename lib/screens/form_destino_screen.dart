import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../models/destino.dart';
import '../providers/destinos_provider.dart';

class FormDestinoScreen extends ConsumerStatefulWidget {
  const FormDestinoScreen({super.key});

  @override
  ConsumerState<FormDestinoScreen> createState() => _FormDestinoScreenState();
}

class _FormDestinoScreenState extends ConsumerState<FormDestinoScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombreCtrl = TextEditingController();
  final _descripcionCtrl = TextEditingController();
  final _imagenCtrl = TextEditingController();
  final _paisCtrl = TextEditingController();
  final _continenteCtrl = TextEditingController();
  final _climaCtrl = TextEditingController();
  final _costoCtrl = TextEditingController();

  String? _editId;
  bool _iniciado = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_iniciado) return;
    _iniciado = true;

    final id = ModalRoute.of(context)?.settings.arguments as String?;
    if (id != null) {
      final destinos = ref.read(destinosProvider);
      final d = destinos.firstWhere((d) => d.id == id);
      _editId = d.id;
      _nombreCtrl.text = d.nombre;
      _descripcionCtrl.text = d.descripcion;
      _imagenCtrl.text = d.imagen;
      _paisCtrl.text = d.pais;
      _continenteCtrl.text = d.continente;
      _climaCtrl.text = d.clima;
      _costoCtrl.text = d.costoEstimado.toStringAsFixed(0);
    }
  }

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _descripcionCtrl.dispose();
    _imagenCtrl.dispose();
    _paisCtrl.dispose();
    _continenteCtrl.dispose();
    _climaCtrl.dispose();
    _costoCtrl.dispose();
    super.dispose();
  }

  void _guardar() {
    if (!_formKey.currentState!.validate()) return;

    final destino = Destino(
      id: _editId ?? const Uuid().v4(),
      nombre: _nombreCtrl.text.trim(),
      descripcion: _descripcionCtrl.text.trim(),
      imagen: _imagenCtrl.text.trim(),
      pais: _paisCtrl.text.trim(),
      continente: _continenteCtrl.text.trim(),
      clima: _climaCtrl.text.trim(),
      costoEstimado: double.tryParse(_costoCtrl.text.trim()) ?? 0,
    );

    if (_editId != null) {
      ref.read(destinosProvider.notifier).modificar(destino);
    } else {
      ref.read(destinosProvider.notifier).agregar(destino);
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final esEdicion = _editId != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(esEdicion ? 'Editar destino' : 'Nuevo destino'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _campo('Nombre', _nombreCtrl, Icons.place),
              _campo('Descripción', _descripcionCtrl, Icons.description,
                  maxLines: 3),
              _campo('URL de imagen', _imagenCtrl, Icons.image),
              _campo('País', _paisCtrl, Icons.flag),
              _campo('Continente', _continenteCtrl, Icons.public),
              _campo('Clima', _climaCtrl, Icons.thermostat),
              _campo('Costo estimado (USD)', _costoCtrl, Icons.attach_money,
                  teclado: TextInputType.number),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _guardar,
                  icon: Icon(esEdicion ? Icons.save : Icons.add),
                  label: Text(esEdicion ? 'Guardar cambios' : 'Agregar destino'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _campo(
    String label,
    TextEditingController ctrl,
    IconData icon, {
    int maxLines = 1,
    TextInputType teclado = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: ctrl,
        maxLines: maxLines,
        keyboardType: teclado,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
        ),
        validator: (v) {
          if (v == null || v.trim().isEmpty) return 'Este campo es obligatorio';
          if (label.contains('Costo') &&
              (double.tryParse(v.trim()) == null ||
                  double.parse(v.trim()) <= 0)) {
            return 'Ingresá un valor numérico válido';
          }
          return null;
        },
      ),
    );
  }
}
