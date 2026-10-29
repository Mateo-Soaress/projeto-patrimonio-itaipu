import 'package:flutter/material.dart';
import 'package:sistema_patrimonios/models/Item.dart';
import 'package:sistema_patrimonios/views/item_page.dart';

class CollectedItemsPage extends StatelessWidget {
  const CollectedItemsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    final items = [
      Item(
        numero: 1,
        descricao: "Computador Daten",
        situacao: "BOM",
        localizacao: "Laboratorio",
      ),
      Item(
        numero: 2,
        descricao: "Computador Lenovo",
        situacao: "BOM",
        localizacao: "Laboratorio",
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('Itens Coletados', style: textTheme.titleLarge),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new_rounded),
        ),
        backgroundColor: Theme.of(context).colorScheme.surfaceTint,
      ),
      body: ListView.builder(
        scrollDirection: Axis.vertical,
        itemCount: items.length,
        itemBuilder: (context, index) => ItemCard(item: items[index]),
      ),
    );
  }
}

class ItemCard extends StatelessWidget {
  const ItemCard({super.key, required this.item, this.hideInfo = true});
  final Item item;
  final bool hideInfo;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: ((context) => ItemPage(item: item))),
        );
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: BoxBorder.all(),
          borderRadius: BorderRadius.circular(40),
        ),
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text("Número:", style: TextStyle(fontWeight: FontWeight.bold)),
            Text("${item.numero}"),
            SizedBox(height: 20),
            Text("Descrição:", style: TextStyle(fontWeight: FontWeight.bold)),
            Text(item.descricao),
            Visibility(
              visible: !hideInfo,
              child: Column(
                children: [
                  SizedBox(height: 20),
                  Text(
                    "Situação:",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(item.situacao),
                  SizedBox(height: 20),
                  Text(
                    "Localização:",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(item.localizacao),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
