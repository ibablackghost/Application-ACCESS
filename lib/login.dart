part of 'main.dart';

class LoginPage extends StatefulWidget {
  final Demo demo;
  const LoginPage({super.key, required this.demo});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final user = TextEditingController();
  final password = TextEditingController();
  bool obscure = true, remember = true, loading = false;

  @override
  void dispose() {
    user.dispose();
    password.dispose();
    super.dispose();
  }

  void enter() async {
    setState(() => loading = true);
    await Future<void>.delayed(const Duration(milliseconds: 650));
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (_, animation, __) => const Shell(),
        transitionsBuilder: (_, animation, __, child) => FadeTransition(
          opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
          child: child,
        ),
        transitionDuration: const Duration(milliseconds: 500),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: dark
                      ? [night, const Color(0xff102b4d)]
                      : [const Color(0xffeef4ff), snow],
                ),
              ),
            ),
          ),
          Positioned(
            top: -110,
            right: -80,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                color: const Color(0xff0ea69a).withValues(alpha: .18),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 440),
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: .94, end: 1),
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.easeOut,
                  builder: (_, scale, child) => Transform.scale(scale: scale, child: child),
                  child: Card(
                    elevation: 0,
                    color: Theme.of(context).cardColor.withValues(alpha: .96),
                    shape: RoundedRectangleBorder(borderRadius: rad(28)),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(28, 30, 28, 26),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Center(child: Image.asset('assets/cgf-access.png', width: 82, height: 82)),
                          gap(14),
                          t('Bienvenue sur CGF Access', 24, Theme.of(context).colorScheme.onSurface, 800, align: TextAlign.center),
                          gap(6),
                          t('Votre marché BRVM, simplement.', 14, Theme.of(context).hintColor, 600, align: TextAlign.center),
                          gap(28),
                          TextField(
                            controller: user,
                            decoration: const InputDecoration(labelText: 'Identifiant', prefixIcon: Icon(LucideIcons.user)),
                            textInputAction: TextInputAction.next,
                          ),
                          gap(12),
                          TextField(
                            controller: password,
                            obscureText: obscure,
                            decoration: InputDecoration(
                              labelText: 'Mot de passe',
                              prefixIcon: const Icon(LucideIcons.lock),
                              suffixIcon: IconButton(
                                onPressed: () => setState(() => obscure = !obscure),
                                icon: Icon(obscure ? LucideIcons.eye : LucideIcons.eyeOff),
                              ),
                            ),
                            onSubmitted: (_) => enter(),
                          ),
                          gap(5),
                          Row(
                            children: [
                              Checkbox(value: remember, onChanged: (v) => setState(() => remember = v ?? false)),
                              t('Se souvenir de moi', 13, Theme.of(context).hintColor, 600),
                              const Spacer(),
                              TextButton(onPressed: () {}, child: t('Aide', 13, blue, 700)),
                            ],
                          ),
                          gap(10),
                          FilledButton(
                            onPressed: loading ? null : enter,
                            style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: rad(14))),
                            child: loading ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: white)) : t('Se connecter', 15, white, 800),
                          ),
                          gap(16),
                          t('Mode présentation · données de marché en lecture seule', 11, Theme.of(context).hintColor, 600, align: TextAlign.center),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
