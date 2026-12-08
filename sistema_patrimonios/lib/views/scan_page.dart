import 'package:material_ui/material_ui.dart';
import 'package:sistema_patrimonios/models/Item.dart';
import 'package:sistema_patrimonios/views/collected_items_page.dart';
import 'package:sistema_patrimonios/views/divergence_form_page.dart';
import 'package:sistema_patrimonios/views/home_page.dart';
import 'package:sistema_patrimonios/views/uorg_page.dart';

class ScanPage extends StatelessWidget {
  ScanPage({super.key});

  final Item item = Item(
    numero: 1000,
    descricao: "Mouse sem fio recarregável",
    situacao: "Recuperável",
    localizacao: "localizacao",
  );

  final _formKey = GlobalKey<FormState>();
  final TextEditingController _patrimonioController = TextEditingController();

  void dispose() {
    _patrimonioController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text('Coletar', style: textTheme.titleLarge)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  StandardButton(
                    label: "Escanear",
                    icon: Icons.camera_alt,
                    destiny: DivergenceFormPage(item: item),
                  ),
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        NumberInput(
                          label: "Digite o número do patrimônio",
                          controller: _patrimonioController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Digite um número para encontrar';
                            }
                            return null;
                          },
                        ),
                        SimpleButton(
                          label: "Confirmar",
                          destiny: DivergenceFormPage(item: item),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            StandardButton(
              label: "Consultar leituras",
              icon: Icons.inventory,
              destiny: CollectedItemsPage(),
            ),
          ],
        ),
      ),
    );
  }
}

class NumberInput extends StatelessWidget {
  const NumberInput({
    super.key,
    required this.label,
    required this.controller,
    required this.validator,
  });

  final String label;
  final TextEditingController controller;
  final FormFieldValidator validator;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceDim,
        borderRadius: BorderRadius.circular(15),
        border: BoxBorder.fromSTEB(bottom: BorderSide(width: 2)),
      ),
      width: MediaQuery.sizeOf(context).width * 0.6,
      child: TextFormField(
        keyboardType: TextInputType.number,
        controller: controller,
        validator: validator,
        decoration: InputDecoration(
          hintText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
        ),
      ),
    );
  }
}
