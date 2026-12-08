import 'package:material_ui/material_ui.dart';
import 'package:sistema_patrimonios/views/info_page.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text('Configurações', style: textTheme.titleLarge)),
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
          SettingsButton(
            label: "Sobre",
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: ((context) => InfoPage())),
              );
            },
            icon: Icons.info,
          ),
        ],
      ),
      backgroundColor: colorScheme.surfaceContainer,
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
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Container(
      margin: EdgeInsets.only(top: 16),
      child: TextButton.icon(
        onPressed: onPressed,
        label: Text(label, style: Theme.of(context).textTheme.labelSmall),
        icon: Icon(icon),
        style: TextButton.styleFrom(
          fixedSize: Size(MediaQuery.sizeOf(context).width, 60),
          iconSize: 30,
          iconColor: colorScheme.onPrimaryFixed,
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
