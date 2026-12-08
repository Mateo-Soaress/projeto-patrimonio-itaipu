import 'package:material_ui/material_ui.dart';
import 'package:sistema_patrimonios/views/settings_page.dart';
import 'package:sistema_patrimonios/views/uorg_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text('Centro de Ações', style: textTheme.titleLarge),
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: ((context) => SettingsPage())),
            );
          },
          icon: Icon(Icons.settings),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 24, bottom: 24),
          child: Column(
            children: [
              Text('[Nome do Sistema]', style: textTheme.titleMedium),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    StandardButton(
                      label: "Coletar",
                      icon: Icons.document_scanner,
                      destiny: UorgPage(),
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
              Image.asset(
                'assets/brands/reitoria-horizontal-1.png',
                alignment: Alignment.bottomCenter,
                width: MediaQuery.sizeOf(context).width * 0.35,
              ),
            ],
          ),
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
  final Widget destiny;

  @override
  State<StandardButton> createState() => _StandardButtonState();
}

class _StandardButtonState extends State<StandardButton> {
  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Container(
      margin: EdgeInsets.all(16),
      child: TextButton.icon(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: ((context) => widget.destiny)),
          );
        },
        label: Center(
          child: Text(
            widget.label,
            style: TextStyle(
              color: colorScheme.onInverseSurface,
              fontSize: MediaQuery.sizeOf(context).height * 0.02,
            ),
          ),
        ),
        icon: Icon(widget.icon),
        style: TextButton.styleFrom(
          backgroundColor: colorScheme.surfaceTint,
          fixedSize: Size(
            MediaQuery.sizeOf(context).width * 0.6,
            MediaQuery.sizeOf(context).height * 0.07,
          ),
          iconSize: MediaQuery.sizeOf(context).height * 0.035,
          iconColor: colorScheme.onPrimaryFixed,
          alignment: Alignment.centerLeft,
        ),
      ),
    );
  }
}
