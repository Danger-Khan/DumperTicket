// Author::ImaadUllahKhanYameen
// Bottom-tab scaffold shared by both apps. Content is capped at 560 px wide
// and centred on tablets, as in the designs.
import 'package:material_ui/material_ui.dart';

class TabSpec {
  const TabSpec({required this.icon, required this.label, required this.page});

  final IconData icon;
  final String label;
  final Widget page;
}

class TabShell extends StatefulWidget {
  const TabShell({super.key, required this.tabs});

  final List<TabSpec> tabs;

  @override
  State<TabShell> createState() => _TabShellState();
}

class _TabShellState extends State<TabShell> {
  var _index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: IndexedStack(index: _index, children: [for (final t in widget.tabs) t.page]),
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: [for (final t in widget.tabs) NavigationDestination(icon: Icon(t.icon), label: t.label)],
      ),
    );
  }
}

/// Placeholder for screens not built yet. Names the design file to follow.
class TodoPage extends StatelessWidget {
  const TodoPage(this.title, {super.key, required this.design});

  final String title;
  final String design; // e.g. 'design/png/EngHome.png'

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: t.headlineMedium),
          const SizedBox(height: 12),
          Text('To build: see $design', style: t.bodySmall),
        ],
      ),
    );
  }
}
