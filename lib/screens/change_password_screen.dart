import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
//import 'package:flutter_gen/gen_l10n/app_localizations.dart';


class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() =>
      _ChangePasswordScreenState();
}

class _ChangePasswordScreenState
    extends State<ChangePasswordScreen> {

  final _formKey = GlobalKey<FormState>();

  final currentPasswordController =
      TextEditingController();

  final newPasswordController =
      TextEditingController();

  final confirmPasswordController =
      TextEditingController();

  bool hideCurrentPassword = true;
  bool hideNewPassword = true;
  bool hideConfirmPassword = true;

  bool isLoading = false;

  //---------------------------------------------------------
  // Change Password
  //---------------------------------------------------------

  bool isStrongPassword(String password) {
  final regex = RegExp(
    r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&^#()_+\-=\[\]{};:"\\|,.<>\/]).{8,}$',
  );
  return regex.hasMatch(password);
}

  Future<void> changePassword() async {

    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (newPasswordController.text !=
        confirmPasswordController.text) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Passwords do not match.",
          ),
        ),
      );

      return;
    }

    setState(() {
      isLoading = true;
    });

    try {

      final user = FirebaseAuth.instance.currentUser!;

      final credential =
          EmailAuthProvider.credential(

        email: user.email!,

        password:
            currentPasswordController.text.trim(),

      );

      await user.reauthenticateWithCredential(
        credential,
      );
            await user.updatePassword(
        newPasswordController.text.trim(),
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.green,
          content: Text(
            "Password updated successfully.",
          ),
        ),
      );

      currentPasswordController.clear();
      newPasswordController.clear();
      confirmPasswordController.clear();

      Navigator.pop(context);

    } on FirebaseAuthException catch (e) {

      String message = "Something went wrong.";

      switch (e.code) {

        case "wrong-password":
          message = "Current password is incorrect.";
          break;

        case "invalid-credential":
          message = "Current password is incorrect.";
          break;

        case "weak-password":
          message =
              "Password should be at least 6 characters.";
          break;

        case "requires-recent-login":
          message =
              "Please login again and try.";
          break;

        default:
          message = e.message ?? message;

      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
        ),
      );

    } catch (e) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
        ),
      );

    }

    setState(() {
      isLoading = false;
    });

  }

  //---------------------------------------------------------
// UI
//---------------------------------------------------------

@override
Widget build(BuildContext context) {

  return Scaffold(

    appBar: AppBar(
      title: const Text("Change Password"),
      backgroundColor: Colors.deepOrange,
      foregroundColor: Colors.white,
    ),

    body: SingleChildScrollView(

      padding: const EdgeInsets.all(20),

      child: Form(

        key: _formKey,

        child: Column(

          children: [

            const CircleAvatar(
              radius: 45,
              backgroundColor: Colors.deepOrange,
              child: Icon(
                Icons.lock_reset,
                color: Colors.white,
                size: 45,
              ),
            ),

            const SizedBox(height: 30),

            //-----------------------------------------
            // Current Password
            //-----------------------------------------

            TextFormField(

              controller: currentPasswordController,

              obscureText: hideCurrentPassword,

              decoration: InputDecoration(

                labelText: "Current Password",

                border: const OutlineInputBorder(),

                prefixIcon: const Icon(Icons.lock),

                suffixIcon: IconButton(

                  icon: Icon(

                    hideCurrentPassword
                        ? Icons.visibility
                        : Icons.visibility_off,

                  ),

                  onPressed: () {

                    setState(() {

                      hideCurrentPassword =
                          !hideCurrentPassword;

                    });

                  },

                ),

              ),

              validator: (value) {

                if (value == null || value.isEmpty) {

                  return "Enter current password";

                }

                return null;

              },

            ),

            const SizedBox(height: 20),

            //-----------------------------------------
            // New Password
            //-----------------------------------------

            TextFormField(

              controller: newPasswordController,

              obscureText: hideNewPassword,

              decoration: InputDecoration(

                labelText: "New Password",

                border: const OutlineInputBorder(),

                prefixIcon: const Icon(Icons.lock_outline),

                suffixIcon: IconButton(

                  icon: Icon(

                    hideNewPassword
                        ? Icons.visibility
                        : Icons.visibility_off,

                  ),

                  onPressed: () {

                    setState(() {

                      hideNewPassword =
                          !hideNewPassword;

                    });

                  },

                ),

              ),

              /*validator: (value) {

                if (value == null || value.isEmpty) {

                  return "Enter new password";

                }

                if (value.length < 6) {

                  return "Password must be at least 6 characters";

                }

                return null;

              },*/

              validator: (value) {
  if (value == null || value.trim().isEmpty) {
    return "Enter new password";
  }

  if (value == currentPasswordController.text.trim()) {
    return "New password cannot be same as current password";
  }

  if (!isStrongPassword(value.trim())) {
    return "Password must contain uppercase, lowercase, number & special character";
  }

  return null;
},

            ),

            const SizedBox(height: 20),

            //-----------------------------------------
            // Confirm Password
            //-----------------------------------------

            TextFormField(

              controller: confirmPasswordController,

              obscureText: hideConfirmPassword,

              decoration: InputDecoration(

                labelText: "Confirm Password",

                border: const OutlineInputBorder(),

                prefixIcon: const Icon(Icons.lock_clock),

                suffixIcon: IconButton(

                  icon: Icon(

                    hideConfirmPassword
                        ? Icons.visibility
                        : Icons.visibility_off,

                  ),

                  onPressed: () {

                    setState(() {

                      hideConfirmPassword =
                          !hideConfirmPassword;

                    });

                  },

                ),

              ),

              /* validator: (value) {

                if (value == null || value.isEmpty) {

                  return "Confirm your password";

                }

                return null;

              },*/
              validator: (value) {
  if (value == null || value.trim().isEmpty) {
    return "Confirm your password";
  }

  if (value.trim() != newPasswordController.text.trim()) {
    return "Passwords do not match";
  }

  return null;
},

            ),

            const SizedBox(height: 35),

            //-----------------------------------------
            // Update Button
            //-----------------------------------------

            SizedBox(

              width: double.infinity,

              height: 55,

              child: ElevatedButton.icon(

                onPressed:
                    isLoading ? null : changePassword,

                style: ElevatedButton.styleFrom(

                  backgroundColor: Colors.deepOrange,

                  foregroundColor: Colors.white,

                ),

                icon: isLoading
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Icon(Icons.save),

                label: Text(

                  isLoading
                      ? "Updating..."
                      : "Update Password",

                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),

                ),

              ),

            ),

          ],

        ),

      ),

    ),

  );

}

}