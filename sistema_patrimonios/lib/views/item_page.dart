import 'package:flutter/material.dart';
import 'package:sistema_patrimonios/models/Item.dart';
import 'package:sistema_patrimonios/views/collected_items_page.dart';
import 'package:sistema_patrimonios/views/divergence_form_page.dart';
import 'package:sistema_patrimonios/views/home_page.dart';

class ItemPage extends StatelessWidget {
  const ItemPage({super.key, required this.item});
  final Item item;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Dados do Item',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new_rounded),
        ),
        backgroundColor: Theme.of(context).colorScheme.surfaceTint,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ItemCard(item: item, hideInfo: false),
            StandardButton(
              destiny: DivergenceFormPage(item: item),
              icon: Icons.compare_arrows_rounded,
              label: "Registrar divergência",
            ),
          ],
        ),
      ),
    );
  }
}
