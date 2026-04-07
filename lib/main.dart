import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: FormularioScreen());
  }
}

class FormularioScreen extends StatefulWidget {
  const FormularioScreen({super.key});

  @override
  State<FormularioScreen> createState() => _FormularioScreenState();
}

class _FormularioScreenState extends State<FormularioScreen> {
  final _formKey = GlobalKey<FormState>();

  String nombre = '';
  String apellido = '';
  String correo = '';
  String telefono = '';
  String tipoUsuario = '';
  String pais = '';
  DateTime? fecha;

  final List<String> paises = [
    "Colombia",
    "Estados Unidos",
    "Japon",
    "Francia",
    "España",
  ];

  final TextEditingController _dateController = TextEditingController();

  Future<void> seleccionarFecha() async {
    final DateTime? picker = await showDatePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );
    if (picker != null) {
      setState(() {
        fecha = picker;
        _dateController.text = "${picker.day}/${picker.month}/${picker.year}";
      });
    }
  }

  @override
  void dispose() {
    _dateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Formulario")),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  decoration: const InputDecoration(
                    labelText: "Nombre del usuario",
                  ),
                  validator: (value) => value == null || value.isEmpty
                      ? "nombre obligatorio"
                      : null,
                ),
                TextFormField(
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  decoration: const InputDecoration(
                    labelText: "Apellido del usuario",
                  ),
                  validator: (value) => value == null || value.isEmpty
                      ? "apellido obligatorio"
                      : null,
                ),
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: "Correo electrónico",
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "correo obligatorio";
                    }
                    if (!RegExp(
                      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                    ).hasMatch(value)) {
                      return "correo no válido";
                    }
                    return null;
                  },
                ),
                TextFormField(
                  decoration: const InputDecoration(labelText: "Telefono"),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "telefono obligatorio";
                    }
                    if (value.length < 7) {
                      return "telefono no válido";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 8),
                RadioListTile<String>(
                  title: const Text("Interno"),
                  value: "Interno",
                  groupValue: tipoUsuario,
                  onChanged: (value) {
                    setState(() {
                      tipoUsuario = value ?? '';
                    });
                  },
                ),
                RadioListTile<String>(
                  title: const Text("Externo"),
                  value: "Externo",
                  groupValue: tipoUsuario,
                  onChanged: (value) {
                    setState(() {
                      tipoUsuario = value ?? '';
                    });
                  },
                ),
                DropdownButtonFormField<String>(
                  decoration: const InputDecoration(labelText: "Pais"),
                  value: pais.isEmpty ? null : pais,
                  items: paises
                      .map(
                        (element) => DropdownMenuItem<String>(
                          value: element,
                          child: Text(element),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      pais = value ?? '';
                    });
                  },
                  validator: (value) => value == null || value.isEmpty
                      ? "selecciona un pais"
                      : null,
                ),
                TextFormField(
                  controller: _dateController,
                  readOnly: true,
                  onTap: seleccionarFecha,
                  decoration: const InputDecoration(
                    labelText: "Fecha",
                    suffixIcon: Icon(Icons.calendar_month),
                  ),
                ),
                ElevatedButton(
                  onPressed: (){
                    if(_formKey.currentState!.validate()){
                      _formKey.currentState!.save();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Enviado"))
                      );
                    }
                  }, 
                  child: Text("Save")
                  )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
