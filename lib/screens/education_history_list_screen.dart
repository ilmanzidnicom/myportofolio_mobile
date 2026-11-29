import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/edhistory.dart';
import 'package:myportofolio_mobile/screens/edhistory_detail_screen.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';
import 'package:myportofolio_mobile/widgets/main_app_bar.dart';
import 'package:provider/provider.dart';

class EdHistoryListScreen extends StatefulWidget {
  const EdHistoryListScreen({super.key});

  @override
  State<EdHistoryListScreen> createState() => _EdHistoryListScreenState();
}

class _EdHistoryListScreenState extends State<EdHistoryListScreen> {
  late Future<List<EdHistory>> _edhistoriesFuture;

  @override
  void initState() {
    super.initState();
    _edhistoriesFuture = context.read<ApiClient>().getEdHistory();
  }

  Future<void> _reload() async {
    final future = context.read<ApiClient>().getEdHistory();
    setState(() {
      _edhistoriesFuture = future;
    });
    await future;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MainAppBar(title: "Achievements: Education History"),
      drawer: LeftDrawer(),
      body: FutureBuilder<List<EdHistory>>(
        future: _edhistoriesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Failed to load Education History: ${snapshot.error}',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      onPressed: _reload,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            );
          }

          final edhistories = snapshot.data ?? const <EdHistory>[];

          // When projects is empty, return a centered 'No projects found.' message
          // wrapped in RefreshIndicator + SingleChildScrollView(physics: AlwaysScrollableScrollPhysics())
          // so pull-to-refresh still works on an empty list.
          if (edhistories.isEmpty) {
            return RefreshIndicator(
              onRefresh: _reload,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: const [
                  SizedBox(
                    height: 300,
                    child: Center(child: Text('No education history found.')),
                  ),
                ],
              ),
            );
          }

          // Return a RefreshIndicator (onRefresh: _reload) wrapping a
          // ListView.builder that renders a Card/ListTile for each project
          // (showing project.title, project.techStack, and project.description)
          // and navigates to ProjectDetailScreen(project: project) on tap.
          return RefreshIndicator(
            onRefresh: _reload,
            child: ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: edhistories.length,
              itemBuilder: (context, index) {
                final edhistory = edhistories[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: ListTile(
                    title: Text(edhistory.educationTitle),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 6),
                        Text(
                          '${edhistory.startedAtYear} - ${edhistory.endedAtYear ?? 'Present'}',
                        ),
                        const SizedBox(height: 4),
                        Text(edhistory.school),
                        const SizedBox(height: 4),
                        Text(edhistory.description),
                      ],
                    ),
                    isThreeLine: true,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              EdHistoryDetailScreen(edhistory: edhistory),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          );

          //return const SizedBox.shrink();
        },
      ),
    );
  }
}
