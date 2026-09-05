import 'package:flutter/material.dart';
import 'package:sistema_patrimonios/views/settings_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Centro de Ações'),
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: ((context) => SettingsPage())),
            );
          },
          icon: Icon(Icons.settings),
        ),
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
            color: Theme.of(context).colorScheme.onInverseSurface,
          ),
        ),
        icon: Icon(widget.icon),
        style: TextButton.styleFrom(
          backgroundColor: Theme.of(context).colorScheme.surfaceTint,
          fixedSize: Size(170, 45),
          iconSize: 25,
          iconColor: Theme.of(context).colorScheme.onPrimaryFixed,
          alignment: Alignment.centerLeft,
        ),
      ),
    );
  }
}
