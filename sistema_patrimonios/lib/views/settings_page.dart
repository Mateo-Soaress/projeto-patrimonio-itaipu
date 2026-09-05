import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Configurações'),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_rounded),
        ),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: Column(
        children: [
          SettingsButton(
            label: "Remover inventário",
            onPressed: () {},
            icon: Icons.delete_rounded,
          ),
          SettingsButton(
            label: "Selecionar modo de leitura",
            onPressed: () {},
            icon: Icons.document_scanner,
          ),
          SettingsButton(
            label: "Selecionar pasta local",
            onPressed: () {},
            icon: Icons.folder,
          ),
          SettingsButton(label: "Sobre", onPressed: () {}, icon: Icons.info),
        ],
      ),
      backgroundColor: Theme.of(context).colorScheme.surfaceContainer,
    );
  }
}

class SettingsButton extends StatelessWidget {
  const SettingsButton({
    super.key,
    required this.label,
    required this.onPressed,
    required this.icon,
  });

  final String label;
  final Function() onPressed;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 16),
      child: TextButton.icon(
        onPressed: onPressed,
        label: Text(
          label,
          style: TextStyle(
            fontSize: 15,
            color: Theme.of(context).colorScheme.onSurface,
            fontWeight: FontWeight.bold,
          ),
        ),
        icon: Icon(icon),
        style: TextButton.styleFrom(
          fixedSize: Size(MediaQuery.sizeOf(context).width, 60),
          iconSize: 30,
          iconColor: Theme.of(context).colorScheme.onPrimaryFixed,
          alignment: Alignment.centerLeft,
          side: BorderSide(width: 2),
          padding: EdgeInsetsGeometry.all(12),
          shape: LinearBorder(
            side: BorderSide(width: 3),
            top: LinearBorderEdge(),
            bottom: LinearBorderEdge(),
          ),
        ),
      ),
    );
  }
}
