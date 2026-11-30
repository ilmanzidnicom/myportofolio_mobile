import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/edhistory.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';
import 'package:myportofolio_mobile/widgets/main_app_bar.dart';

class EdHistoryDetailScreen extends StatelessWidget {
  const EdHistoryDetailScreen({super.key, required this.edhistory});

  final EdHistory edhistory;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MainAppBar(title: "Education History Detail"),
      drawer: LeftDrawer(),
      body: Placeholder(),
    );
  }
}
