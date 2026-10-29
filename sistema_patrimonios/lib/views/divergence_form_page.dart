import 'package:flutter/material.dart';
import 'package:sistema_patrimonios/models/Item.dart';
import 'package:sistema_patrimonios/views/collected_items_page.dart';

class DivergenceFormPage extends StatelessWidget {
  const DivergenceFormPage({super.key, required this.item});
  final Item item;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text('Formulário', style: textTheme.titleLarge),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new_rounded),
        ),
        backgroundColor: Theme.of(context).colorScheme.surfaceTint,
      ),
      body: Column(
        children: [
          Container(
            decoration: BoxDecoration(),
            child: Column(children: [ItemCard(item: item, hideInfo: false)]),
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

  final TextEditingController _situacaoController = TextEditingController();

  final TextEditingController _localizacaoController = TextEditingController();

  void dipose() {
    _descricaoController.dispose();
    _situacaoController.dispose();
    _localizacaoController.dispose();
  }

  @override
  void initState() {
    super.initState();
    _descricaoController.text = widget.item.descricao;
    _situacaoController.text = widget.item.situacao;
    _localizacaoController.text = widget.item.localizacao;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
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
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text(
              "Número divergente:",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 20),
            Text(
              "Descrição divergente:",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            TextFormField(),
            SizedBox(height: 20),
            Text(
              "Situação: divergente",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            TextFormField(),
            SizedBox(height: 20),
            Text(
              "Localização: divergente",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            TextFormField(),
          ],
        ),
      ),
    );
  }
}
