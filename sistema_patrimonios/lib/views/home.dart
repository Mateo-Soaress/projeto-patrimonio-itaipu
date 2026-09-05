import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Centro de Ações'),
        leading: IconButton(onPressed: () => {}, icon: Icon(Icons.settings)),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: Center(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: Text('[Nome do Sistema]', style: TextStyle(fontSize: 30)),
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  StandardButton(
                    label: "Coletar",
                    icon: Icons.document_scanner,
                    destiny: HomePage(),
                  ),
                  StandardButton(
                    label: "Carregar Arquivo",
                    icon: Icons.file_open_rounded,
                    destiny: HomePage(),
                  ),
                  StandardButton(
                    label: "Gerar Arquivo",
                    icon: Icons.file_download_outlined,
                    destiny: HomePage(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class StandardButton extends StatefulWidget {
  const StandardButton({
    super.key,
    required this.label,
    required this.icon,
    required this.destiny,
  });

  final String label;
  final IconData icon;
  final Object destiny;

  @override
  State<StandardButton> createState() => _StandardButtonState();
}

class _StandardButtonState extends State<StandardButton> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      child: TextButton.icon(
        onPressed: () => {},
        label: Text(
          widget.label,
          style: TextStyle(
            color: Theme.of(context).colorScheme.onPrimaryFixedVariant,
          ),
        ),
        icon: Icon(widget.icon),
        style: ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(
            Theme.of(context).colorScheme.primaryFixedDim,
          ),
          fixedSize: WidgetStatePropertyAll(Size(170, 45)),
          iconSize: WidgetStatePropertyAll(25),
          iconColor: WidgetStatePropertyAll(
            Theme.of(context).colorScheme.onPrimaryFixed,
          ),
          alignment: Alignment.centerLeft,
        ),
      ),
    );
  }
}
