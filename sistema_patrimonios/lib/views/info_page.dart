import 'package:material_ui/material_ui.dart';

class InfoPage extends StatelessWidget {
  const InfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text('Informações', style: textTheme.titleLarge)),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              height: 260,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Aplicativo desenvolvido em regência de bolsa, com o intuito de auxiliar no gerenciamento de patrimônios.',
                  ),
                  Text('Professor orientador: Profº Carlos Eduardo Maffini'),
                  Text('Bolsista: Mateo Soares Rodrigues'),
                  Text('Instituição: IFPR - Campus Curitiba'),
                  Text('Orgão parceiro: Itaipu Parquetec'),
                ],
              ),
            ),
            Column(
              children: [
                Text("\u00A9 2026"),
                Image.asset(
                  'assets/brands/reitoria-horizontal-1.png',
                  alignment: Alignment.bottomCenter,
                  width: MediaQuery.sizeOf(context).width * 0.35,
                ),
              ],
            ),
          ],
        ),
      ),
      backgroundColor: colorScheme.surfaceContainer,
    );
  }
}
