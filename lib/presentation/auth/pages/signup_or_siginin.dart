import 'package:material_ui/material_ui.dart';
import 'package:spotify_clone/common/widgets/basic_app_button.dart';
import 'package:spotify_clone/core/configs/theme/app_colors.dart';

class SignupOrSigninPage extends StatelessWidget {
  const SignupOrSigninPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              const Icon(Icons.music_note, size: 72, color: AppColors.primary),
              const SizedBox(height: 24),
              const Text(
                'Join Spotify',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const Text(
                'Create an account or sign in to start listening.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.grey),
              ),
              const SizedBox(height: 32),
              BasicAppButton(title: 'Create account', onPressed: () {}),
              const SizedBox(height: 16),
              OutlinedButton(onPressed: () {}, child: const Text('Sign in')),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
