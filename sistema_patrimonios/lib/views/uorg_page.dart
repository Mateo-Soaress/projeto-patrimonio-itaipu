import 'package:flutter/material.dart';
import 'package:sistema_patrimonios/models/Uorg.dart';

class UorgPage extends StatelessWidget {
  UorgPage({super.key});

  final List<Uorg> _uorgs = [
    Uorg(codigo: 00001, descricao: "Laboratório de Informática 3"),
    Uorg(codigo: 00002, descricao: "Laboratório de Informática 2"),
  ];

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text('Coleta', style: textTheme.titleLarge),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new_rounded),
        ),
        backgroundColor: colorScheme.surfaceTint,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              child: Text("Selecione a UORG:", style: textTheme.bodyMedium),
            ),
            Expanded(
              child: ListView.builder(
                scrollDirection: Axis.vertical,
                itemCount: _uorgs.length,
                itemBuilder: (context, index) => UorgCard(uorg: _uorgs[index]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class UorgCard extends StatelessWidget {
  const UorgCard({super.key, required this.uorg});

  final Uorg uorg;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Container(
      margin: EdgeInsets.only(top: 16),
      padding: EdgeInsets.only(left: 16, top: 8, right: 16),
      decoration: BoxDecoration(
        border: BoxBorder.all(),
        borderRadius: BorderRadius.circular(40),
      ),
      height: MediaQuery.sizeOf(context).height * 0.2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text("Código Uorg: ${uorg.codigo}", style: textTheme.labelMedium),
          Text("Descrição: ${uorg.descricao}", style: textTheme.labelMedium),
          Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(15),
                child: LinearProgressIndicator(
                  value: 0.25,
                  backgroundColor: colorScheme.surfaceDim,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    colorScheme.surfaceTint,
                  ),
                  minHeight: 15,
                ),
              ),
              Text("1/X", style: textTheme.labelMedium),
            ],
          ),
        ],
      ),
    );
  }
}
