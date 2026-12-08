import 'package:material_ui/material_ui.dart';
import 'package:sistema_patrimonios/models/Item.dart';
import 'package:sistema_patrimonios/views/collected_items_page.dart';
import 'package:sistema_patrimonios/views/home_page.dart';
import 'package:sistema_patrimonios/views/scan_page.dart';

class DivergenceFormPage extends StatelessWidget {
  const DivergenceFormPage({super.key, required this.item});
  final Item item;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text('Formulário', style: textTheme.titleLarge)),
      body: Column(
        children: [
          Container(
            decoration: BoxDecoration(),
            child: Column(
              children: [
                ItemCard(item: item, hideInfo: false),
                FormCard(item: item),
                StandardButton(
                  label: 'Registrar',
                  icon: Icons.check,
                  destiny: ScanPage(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class FormCard extends StatefulWidget {
  const FormCard({super.key, required this.item});
  final Item item;

  @override
  State<FormCard> createState() => _FormCardState();
}

class _FormCardState extends State<FormCard> {
  final TextEditingController _descricaoController = TextEditingController();

  final TextEditingController _localizacaoController = TextEditingController();

  @override
  void dispose() {
    _descricaoController.dispose();
    _localizacaoController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _descricaoController.text = widget.item.descricao;
    _localizacaoController.text = widget.item.localizacao;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.sizeOf(context).height * 0.35,
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: BoxBorder.all(),
        borderRadius: BorderRadius.circular(40),
      ),
      width: double.infinity,
      child: Form(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextInput(
              label: "Descrição divergente:",
              controller: _descricaoController,
              validator: (value) {
                return null;
              },
            ),
            SelectionInput(
              label: "Situação divergente",
              situacaoAtual: widget.item.situacao.toUpperCase(),
              validator: (value) => null,
            ),
            TextInput(
              label: "Localização divergente",
              controller: _localizacaoController,
              validator: (value) {
                return null;
              },
            ),
          ],
        ),
      ),
    );
  }
}

class TextInput extends StatefulWidget {
  const TextInput({
    super.key,
    required this.label,
    required this.controller,
    required this.validator,
  });
  final String label;
  final TextEditingController controller;
  final FormFieldValidator validator;

  @override
  State<TextInput> createState() => _TextInputState();
}

class _TextInputState extends State<TextInput> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label, style: TextStyle(fontWeight: FontWeight.bold)),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: BoxBorder.fromLTRB(bottom: BorderSide(width: 2)),
          ),
          child: TextFormField(
            decoration: InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.all(8),
            ),
            style: Theme.of(context).textTheme.bodyMedium,
            controller: widget.controller,
            validator: widget.validator,
          ),
        ),
      ],
    );
  }
}

class SelectionInput extends StatefulWidget {
  const SelectionInput({
    super.key,
    required this.label,
    required this.validator,
    required this.situacaoAtual,
  });
  final String label;
  final FormFieldValidator validator;
  final String situacaoAtual;

  @override
  State<SelectionInput> createState() => _SelectionInputState();
}

class _SelectionInputState extends State<SelectionInput> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label, style: TextStyle(fontWeight: FontWeight.bold)),
        Container(
          decoration: BoxDecoration(
            border: BoxBorder.fromLTRB(bottom: BorderSide(width: 2)),
            borderRadius: BorderRadius.circular(16),
          ),
          child: DropdownButtonFormField<String>(
            initialValue: widget.situacaoAtual,
            validator: widget.validator,
            enabled: true,
            decoration: InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.all(8),
              suffixIcon: Icon(
                Icons.arrow_drop_down_circle_outlined,
                color: Theme.of(context).colorScheme.onPrimaryFixed,
              ),
            ),
            style: TextStyle(fontSize: 20),
            items: [
              DropdownMenuItem(value: 'BOM', child: Text('BOM')),
              DropdownMenuItem(
                value: 'RECUPERÁVEL',
                child: Text('RECUPERÁVEL'),
              ),
              DropdownMenuItem(
                value: 'IRRECUPERÁVEL',
                child: Text('IRRECUPERÁVEL'),
              ),
              DropdownMenuItem(value: 'OCIOSO', child: Text('OCIOSO')),
              DropdownMenuItem(
                value: 'ANTIECONÔMICO',
                child: Text('ANTIECONÔMICO'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
