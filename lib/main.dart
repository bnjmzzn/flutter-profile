import "package:material_ui/material_ui.dart";

void main() {
  runApp(const ProfileApp());
}

class ProfileApp extends StatelessWidget {
  const ProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = const ColorScheme.dark();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: colorScheme,
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: colorScheme.primary,
            backgroundColor: Colors.transparent,
            side: BorderSide(color: colorScheme.primary.withValues(alpha: 1)),
          ),
        ),
      ),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  void showMessage(BuildContext context, String text) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          content: Text(text),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text("OK"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    final Color mutedColor = Theme.of(context).colorScheme.outline;

    return Scaffold(
      appBar: AppBar(title: const Text("My Profile")),

      body: SafeArea(
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 480),
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    FractionallySizedBox(
                      widthFactor: 0.5,
                      child: AspectRatio(
                        aspectRatio: 1,
                        child: ClipOval(
                          child: Image.asset(
                            "assets/profile.jpg",
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    Text(
                      "Marc Benjamin Reyes",
                      textAlign: TextAlign.center,
                      style: textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      "@bnjmzzn",
                      textAlign: TextAlign.center,
                      style: textTheme.bodyLarge?.copyWith(color: mutedColor),
                    ),

                    const SizedBox(height: 16),

                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                              Text(
                                "1k",
                                style: textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                "Following",
                                style: textTheme.bodyMedium?.copyWith(
                                  color: mutedColor,
                                ),
                              ),
                            ],
                          ),
                        ),

                        Expanded(
                          child: Column(
                            children: [
                              Text(
                                "1.1M",
                                style: textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                "Followers",
                                style: textTheme.bodyMedium?.copyWith(
                                  color: mutedColor,
                                ),
                              ),
                            ],
                          ),
                        ),

                        Expanded(
                          child: Column(
                            children: [
                              Text(
                                "26M",
                                style: textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                "Likes",
                                style: textTheme.bodyMedium?.copyWith(
                                  color: mutedColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    Text(
                        "Hello! just call me Benjamin ;)",
                        textAlign: TextAlign.center,
                        style: textTheme.bodyMedium,
                    ),

                    const SizedBox(height: 16),

                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            icon: const Icon(Icons.link),
                            label: const Text("GitHub"),
                            onPressed: () {
                              showMessage(
                                context,
                                "Follow me on github: @bnjmzzn",
                              );
                            },
                          ),
                        ),

                        const SizedBox(width: 16),

                        Expanded(
                          child: OutlinedButton.icon(
                            icon: const Icon(Icons.link),
                            label: const Text("Discord"),
                            onPressed: () {
                              showMessage(
                                context,
                                "Add me on Discord: @stdoutz",
                              );
                            },
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    Text(
                      "Interests",
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const ListTile(title: Text("- Web Development")),
                    const ListTile(title: Text("- Cyber Security (Pentest)")),
                    const ListTile(title: Text("- Game Development")),

                    const SizedBox(height: 16),

                    Text(
                      "Goals",
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const ListTile(title: Text("- Finish this course")),
                    const ListTile(title: Text("- Become rich")),
                    const SizedBox(height: 16),

                    Text(
                      "Send a message to me",
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const TextField(
                      maxLines: 6,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: "Hello (please be respectful)",
                      ),
                    ),

                    const SizedBox(height: 16),

                    OutlinedButton(
                      onPressed: () {
                        showMessage(
                          context,
                          "Message not sent.\nThe server costs money and I have none.\nKindly support the development by donating Bitcoin to my (very real) address:\n[_1A1zP1eP5QGefi2DMPTfTL5SLmv7DivfNxdxd]\n",
                        );
                      },
                      child: const Text("Send"),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
