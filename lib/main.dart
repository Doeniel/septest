import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MainPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({Key? key}) : super(key: key);

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int? _selectedRepoIndex;
  String? _selectedRepoSection; // 'settings', 'documentation', 'points', etc.

  List<Map<String, dynamic>> _repos = [
    {
      'name': 'Repo Alpha',
      'url': 'https://github.com/alpha',
      'safemode': true,
        'autorebuild': true,
      'prompts': '',
        'style': '/* default stylesheet for repo */\nbody {\n  font-family: Arial, sans-serif;\n  background: #fff;\n  color: #222;\n}\n\n.container {\n  max-width: 900px;\n  margin: 0 auto;\n}\n',
        'post_build_script': '#!/bin/bash\n# post-build script\necho "Build complete"\n',
      'auth': {'user': '', 'pass': ''},
    },
    {
      'name': 'Repo Beta',
      'url': 'https://github.com/beta',
      'safemode': false,
        'autorebuild': false,
      'prompts': '',
        'style': '/* default stylesheet for repo */\nbody {\n  font-family: Arial, sans-serif;\n  background: #fff;\n  color: #222;\n}\n\n.container {\n  max-width: 900px;\n  margin: 0 auto;\n}\n',
        'post_build_script': '#!/bin/bash\n# post-build script\necho "Build complete"\n',
      'auth': {'user': '', 'pass': ''},
    },
  ];

  void _selectRepo(int index, [String? section]) {
    setState(() {
      _selectedRepoIndex = index;
      _selectedRepoSection = section;
    });
  }

  Widget _buildMainContent(BuildContext context) {
    if (_selectedRepoIndex == null) {
      return Center(child: Text('Select a repository from the left.'));
    }
    final repo = _repos[_selectedRepoIndex!];
    switch (_selectedRepoSection) {
      case 'settings':
        return _buildSettingsView(context, repo);
      case 'documentation':
        return _buildDocumentationView(context, repo);
      default:
        return Center(child: Text('Select a section for ${repo['name']}'));
    }
  }

  Widget _buildSettingsView(BuildContext context, Map<String, dynamic> repo) {
    final urlController = TextEditingController(text: repo['url'] ?? '');
    final promptsController = TextEditingController(text: repo['prompts'] ?? '');
    final styleController = TextEditingController(text: repo['style'] ?? '');
  final postBuildController = TextEditingController(text: repo['post_build_script'] ?? '#!/bin/bash\n# post-build script\necho "Build complete"\n');
    final authUserController = TextEditingController(text: repo['auth']?['user'] ?? '');
    final authPassController = TextEditingController(text: repo['auth']?['pass'] ?? '');
  bool safemode = repo['safemode'] ?? false;
  bool autorebuild = repo['autorebuild'] ?? false;

    return StatefulBuilder(builder: (context, setStateSB) {
      return SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Settings for ${repo['name']}', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 16),

            // Repository Card
            Card(
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Repository', style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 8),
                    // subsection padding to show hierarchy
                    Padding(
                      padding: const EdgeInsets.only(left: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextField(
                            controller: urlController,
                            decoration: const InputDecoration(labelText: 'Repository URL'),
                          ),
                          const SizedBox(height: 12),
                          Text('Auth', style: Theme.of(context).textTheme.titleSmall),
                          const SizedBox(height: 8),
                          TextField(
                            controller: authUserController,
                            decoration: const InputDecoration(labelText: 'User'),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: authPassController,
                            decoration: const InputDecoration(labelText: 'Password'),
                            obscureText: true,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Documentation Card (now also contains Style subsection)
            Card(
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Documentation', style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 8),
                    // group subsections and indent them so they're visually nested
                    Padding(
                      padding: const EdgeInsets.only(left: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CheckboxListTile(
                            value: safemode,
                            onChanged: (v) {
                              setStateSB(() {
                                safemode = v ?? false;
                              });
                            },
                            title: const Text('Safemode'),
                            contentPadding: EdgeInsets.zero,
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: promptsController,
                            decoration: const InputDecoration(labelText: 'Additional Prompts'),
                          ),
                          const SizedBox(height: 12),
                          Text('Style', style: Theme.of(context).textTheme.titleMedium),
                          const SizedBox(height: 8),
                          TextField(
                            controller: styleController,
                            decoration: const InputDecoration(labelText: 'CSS File'),
                            maxLines: 12,
                            style: const TextStyle(fontFamily: 'monospace'),
                          ),
                          const SizedBox(height: 12),
                          // Auto rebuild checkbox (part of Repository settings)
                          CheckboxListTile(
                            value: autorebuild,
                            onChanged: (v) {
                              setStateSB(() {
                                autorebuild = v ?? false;
                              });
                            },
                            title: const Text('Auto rebuild after changes'),
                            contentPadding: EdgeInsets.zero,
                          ),
                          const SizedBox(height: 12),
                          // Post build scripts subsection
                          Text('Post build scripts', style: Theme.of(context).textTheme.titleMedium),
                          const SizedBox(height: 8),
                          TextField(
                            controller: postBuildController,
                            decoration: const InputDecoration(labelText: 'Bash script'),
                            maxLines: 8,
                            style: const TextStyle(fontFamily: 'monospace'),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),
            Row(
              children: [
                ElevatedButton(
                  onPressed: () {
                    // save into repo
                    setState(() {
                      repo['url'] = urlController.text;
                      repo['safemode'] = safemode;
                      repo['prompts'] = promptsController.text;
                      repo['style'] = styleController.text;
                      repo['autorebuild'] = autorebuild;
                      repo['post_build_script'] = postBuildController.text;
                      repo['auth'] = {
                        'user': authUserController.text,
                        'pass': authPassController.text,
                      };
                    });
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Settings saved')));
                  },
                  child: const Text('Save'),
                ),
                const SizedBox(width: 12),
                OutlinedButton(
                  onPressed: () {},
                  child: const Text('Cancel'),
                ),
              ],
            ),
          ],
        ),
      );
    });
  }

  Widget _buildDocumentationView(BuildContext context, Map<String, dynamic> repo) {
    // Long dummy documentation to force scrolling
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Documentation for ${repo['name']}', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          for (int i = 0; i < 30; i++) ...[
            Text('Getting Started - Section ${i + 1}', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(
              'This is a long paragraph of dummy getting started text. ' 
              'It explains how to set up the repository, configuration steps, and common pitfalls. ' 
              'Repeat this content to increase length and ensure scrolling is required.\n' 
              'Example commands:\n' 
              '- git clone https://example.com/repo.git\n' 
              '- cd repo\n' 
              '- flutter pub get\n' 
              '\n' 
              'Continue reading for API examples and method definitions.' ,
            ),
            const SizedBox(height: 16),
            Text('Method Definitions', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            for (int m = 0; m < 5; m++) ...[
              Text('Method ${m + 1}', style: Theme.of(context).textTheme.bodyLarge),
              const SizedBox(height: 6),
              Text(
                'Signature: void method${m + 1}(Map<String, dynamic> params)\n' 
                'Description: This method does something useful. Parameters include:\n' 
                '- param1: description\n' 
                '- param2: description\n',
              ),
              const SizedBox(height: 12),
            ],
            const Divider(),
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    try {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Repo Doc Manager'),
          actions: [
            IconButton(
              icon: const Icon(Icons.add),
              tooltip: 'Add Repository',
              onPressed: _showAddRepoDialog,
            ),
          ],
        ),
        body: Column(
          children: [
            // Non-functional search bar under the AppBar
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: SizedBox(
                height: 44,
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search repositories, docs...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 12),
                  ),
                  readOnly: true, // non-functional visual only
                ),
              ),
            ),
            Expanded(
              child: Row(
                children: [
                  Container(
                    width: 260,
                    color: Colors.blueGrey[50],
                    child: ListView(
                      children: _buildRepoList(),
                    ),
                  ),
                  Expanded(
                    child: _buildMainContent(context),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    } catch (e, st) {
      // ignore: avoid_print
      print('[build] exception: $e\n$st');
      return Scaffold(
        appBar: AppBar(title: const Text('Repo Manager')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error, size: 48, color: Colors.red),
              const SizedBox(height: 12),
              Text('An error occurred while building the UI.'),
              const SizedBox(height: 8),
              Text(e.toString()),
            ],
          ),
        ),
      );
    }
  }

  void _showAddRepoDialog() {
    final nameController = TextEditingController();
    final urlController = TextEditingController();

    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add Repository'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Name'),
              ),
              TextField(
                controller: urlController,
                decoration: const InputDecoration(labelText: 'Repository URL'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final name = nameController.text.trim();
                final url = urlController.text.trim();
                if (name.isEmpty) return;
                setState(() {
                  _repos.add({
                    'name': name,
                    'url': url,
                    'safemode': false,
                    'autorebuild': false,
                    'prompts': '',
                    'style': '/* default stylesheet for repo */\nbody {\n  font-family: Arial, sans-serif;\n  background: #fff;\n  color: #222;\n}\n\n.container {\n  max-width: 900px;\n  margin: 0 auto;\n}\n',
                    'post_build_script': '#!/bin/bash\n# post-build script\necho "Build complete"\n',
                    'auth': {'user': '', 'pass': ''},
                  });
                  _selectedRepoIndex = _repos.length - 1;
                  _selectedRepoSection = 'settings';
                });
                Navigator.of(context).pop();
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  List<Widget> _repoChildren(int i) {
    final List<Widget> children = [];
    children.add(ListTile(
      title: const Text('Settings'),
      onTap: () => _selectRepo(i, 'settings'),
    ));
    children.add(ListTile(
      title: const Text('Documentation'),
      onTap: () => _selectRepo(i, 'documentation'),
    ));

    final points = _repos[i]['points'];
    if (points is Iterable) {
      for (final p in points) {
        children.add(ListTile(
          title: Text(p.toString()),
          onTap: () => _selectRepo(i, p.toString()),
        ));
      }
    }

    return children;
  }

  List<Widget> _buildRepoList() {
    final List<Widget> list = [];
    try {
      final repoList = _repos;
      for (int i = 0; i < repoList.length; i++) {
        final r = repoList[i];
        list.add(ExpansionTile(
          title: Text((r['name'] ?? 'Unnamed').toString()),
          children: _repoChildren(i),
        ));
      }
    } catch (e, st) {
      // ignore: avoid_print
      print('[_buildRepoList] exception: $e\n$st');
      return [];
    }

    return list;
  }
}
