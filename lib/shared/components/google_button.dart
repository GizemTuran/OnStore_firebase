import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:onstore/core/services/authenticationProvider.dart';
import 'package:onstore/pages/login_success/login_success_screen.dart';
import 'package:provider/provider.dart';

class GoogleButton extends StatefulWidget {
  const GoogleButton({Key? key}) : super(key: key);

  @override
  State<GoogleButton> createState() => _GoogleButtonState();
}

class _GoogleButtonState extends State<GoogleButton> {
  bool _busy = false;

  Future<void> _signIn() async {
    setState(() => _busy = true);
    final response =
        await context.read<AuthenticationProvider>().signInWithGoogle();
    if (!mounted) return;
    setState(() => _busy = false);
    if (response == "Success") {
      Navigator.popAndPushNamed(context, LoginSuccessScreen.routeName);
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(response)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: _busy ? null : _signIn,
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(52),
        foregroundColor: Colors.black87,
        side: const BorderSide(color: Color(0xFFE6E8EE)),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (_busy)
            const SizedBox.square(
                dimension: 20,
                child: CircularProgressIndicator(strokeWidth: 2))
          else
            SvgPicture.asset("assets/icons/google-icon.svg", height: 20),
          const SizedBox(width: 12),
          const Flexible(child: Text("Continue with Google")),
        ],
      ),
    );
  }
}
