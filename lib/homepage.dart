import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class FrmEmpleado extends StatefulWidget {
  const FrmEmpleado({super.key});

  @override
  State<FrmEmpleado> createState() => _FrmEmpleadoState();
}

class _FrmEmpleadoState extends State<FrmEmpleado> {
  final _formKey = GlobalKey<FormState>();
  final _txtIdentificacion = TextEditingController();
  final _txtNombre = TextEditingController();
  final _txtCelular = TextEditingController();
  final _txtEmail = TextEditingController();
  final _soloLetras = RegExp(r'^[A-Za-zÁÉÍÓÚáéíóúÑñ ]+$');
  final _emailRegex = RegExp(
    r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$',
  );
  String? _generoSeleccionado;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("REGISTRO EMPLEADOS"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  controller: _txtIdentificacion,
                  decoration: const InputDecoration(
                    labelText: 'Identificación max 20 digitos',
                    hintText: "Solo números",
                    prefixIcon: Icon(Icons.badge),
                    border: OutlineInputBorder(),
                    counterText: '',
                  ),
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    // CORRECCIÓN: 20 dígitos, no 10
                    LengthLimitingTextInputFormatter(20),
                  ],
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "La identificación es obligatoria";
                    }
                    return null; // CORRECCIÓN: devolver null si es válido
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  controller: _txtNombre,
                  decoration: const InputDecoration(
                    labelText: "Nombre completo",
                    hintText: "Nombre(s) y apellido(s)",
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(),
                  ),
                  textCapitalization: TextCapitalization.words,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(_soloLetras),
                  ],
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "El nombre es obligatorio";
                    }
                    return null;
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: DropdownButtonFormField<String>(
                  // CORRECCIÓN: se usa 'value', no 'initialValue'
                  value: _generoSeleccionado,
                  decoration: const InputDecoration(
                    labelText: 'Género',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.wc),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'Masculino',
                      child: Text('Masculino'),
                    ),
                    DropdownMenuItem(
                      value: 'Femenino',
                      child: Text('Femenino'),
                    ),
                  ],
                  onChanged: (value) =>
                      setState(() => _generoSeleccionado = value),
                  validator: (value) =>
                      value == null ? 'Selecciona un género' : null,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  controller: _txtCelular,
                  decoration: const InputDecoration(
                    labelText: "Solo número",
                    hintText: "Son 10 digitos",
                    prefixIcon: Icon(Icons.phone),
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(10),
                  ],
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "El número de celular es obligatorio";
                    }
                    if (value.length < 10) {
                      return "El número de celular debe tener 10 digitos";
                    }
                    return null;
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  controller: _txtEmail,
                  decoration: const InputDecoration(
                    labelText: "Email",
                    hintText: "alguien@gmail.com",
                    prefixIcon: Icon(Icons.email),
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.emailAddress,
                  inputFormatters: [
                    // CORRECCIÓN: límite más razonable (por ejemplo 100)
                    LengthLimitingTextInputFormatter(100),
                  ],
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      // CORRECCIÓN: mensaje coherente (era "celular")
                      return "El email es obligatorio";
                    }
                    if (!_emailRegex.hasMatch(value)) {
                      return 'Formato de correo no válido';
                    }
                    return null;
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.save),
                  onPressed: () {
                    final esValido = _formKey.currentState!.validate();
                    if (!esValido) return;

                    // Aquí podrías guardar los datos (ej. base de datos, API)
                    // Por ahora limpiamos los campos y reseteamos el formulario
                    _txtIdentificacion.clear();
                    _txtNombre.clear();
                    _txtCelular.clear();
                    _txtEmail.clear();
                    // CORRECCIÓN: también resetear el dropdown
                    setState(() {
                      _generoSeleccionado = null;
                    });
                    // Opcional: mostrar mensaje de éxito
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Empleado guardado correctamente'),
                      ),
                    );
                  },
                  label: const Text("Guardar"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}