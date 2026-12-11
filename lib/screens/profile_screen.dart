import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

const Color profilePurple = Color(0xFF6C3CE9);

class ProfileScreen extends StatefulWidget {
  final VoidCallback onMyOrders;
  final VoidCallback onMyCart;
  final VoidCallback onMyWishlist;
  final VoidCallback onLogout;

  const ProfileScreen({
    super.key,
    required this.onMyOrders,
    required this.onMyCart,
    required this.onMyWishlist,
    required this.onLogout,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isSaving = false;

  void _showMessage(String text, {int seconds = 3}) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(text), duration: Duration(seconds: seconds)),
      );
  }

  Future<void> _editProfile() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      _showMessage('Please login first.');
      return;
    }

    final result = await showDialog<Map<String, String>>(
      context: context,
      builder: (_) => _EditProfileDialog(
        initialName: user.displayName ?? '',
        initialEmail: user.email ?? '',
      ),
    );

    if (result == null) return;

    await _saveProfile(
      user: user,
      newName: result['name']!,
      newEmail: result['email']!,
      password: result['password']!,
    );
  }

  Future<void> _saveProfile({
    required User user,
    required String newName,
    required String newEmail,
    required String password,
  }) async {
    final currentEmail = user.email ?? '';
    final nameChanged = newName != (user.displayName ?? '');
    final emailChanged =
        newEmail.toLowerCase() != currentEmail.toLowerCase();

    if (!nameChanged && !emailChanged) {
      _showMessage('No changes to save.');
      return;
    }

    if (emailChanged && currentEmail.isEmpty) {
      _showMessage('Your account has no email to verify. Please log in again.');
      return;
    }

    setState(() => _isSaving = true);

    String message = 'Profile updated successfully.';

    try {
      if (nameChanged) {
        await user.updateDisplayName(newName);
      }

      if (emailChanged) {
        // Email badalne se pehle password se dobara verify karna zaroori hai.
        final credential = EmailAuthProvider.credential(
          email: currentEmail,
          password: password,
        );
        await user.reauthenticateWithCredential(credential);

        // Naye email par verification link jata hai.
        // Link kholne ke baad hi email asal mein badalta hai.
        await user.verifyBeforeUpdateEmail(newEmail);

        message =
        'Verification link sent to $newEmail. Open it to finish changing your email.';
      }

      await user.reload();

      if (!mounted) return;

      setState(() => _isSaving = false);
      _showMessage(message, seconds: 6);
    } on FirebaseAuthException catch (error) {
      if (!mounted) return;

      setState(() => _isSaving = false);
      _showMessage(_friendlyError(error));
    } catch (_) {
      if (!mounted) return;

      setState(() => _isSaving = false);
      _showMessage('Something went wrong. Please try again.');
    }
  }

  String _friendlyError(FirebaseAuthException error) {
    switch (error.code) {
      case 'wrong-password':
      case 'invalid-credential':
        return 'Current password is incorrect.';
      case 'invalid-email':
        return 'Enter a valid email address.';
      case 'email-already-in-use':
        return 'This email is already used by another account.';
      case 'requires-recent-login':
        return 'Please log out and log in again, then try once more.';
      case 'too-many-requests':
        return 'Too many attempts. Please try again later.';
      case 'network-request-failed':
        return 'No internet connection. Please try again.';
      default:
        return error.message ?? 'Could not update profile.';
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    final String userName = (user?.displayName?.trim().isNotEmpty ?? false)
        ? user!.displayName!
        : 'SmartBiz Customer';
    final String userEmail = user?.email ?? 'No email available';

    return Scaffold(
      backgroundColor: const Color(0xFFF7F5FF),
      appBar: AppBar(
        title: const Text('My Profile'),
        backgroundColor: profilePurple,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 20),

          CircleAvatar(
            radius: 55,
            backgroundColor: profilePurple,
            child: const Icon(
              Icons.person,
              size: 65,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 15),

          Center(
            child: Text(
              userName,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 5),

          Center(
            child: Text(
              userEmail,
              style: const TextStyle(color: Colors.grey),
            ),
          ),

          const SizedBox(height: 30),

          _profileOption(
            icon: Icons.shopping_bag_outlined,
            title: 'My Orders',
            subtitle: 'View your previous orders',
            onTap: widget.onMyOrders,
          ),

          _profileOption(
            icon: Icons.shopping_cart_outlined,
            title: 'My Cart',
            subtitle: 'View your shopping cart',
            onTap: widget.onMyCart,
          ),

          _profileOption(
            icon: Icons.favorite_border,
            title: 'My Wishlist',
            subtitle: 'View your favourite products',
            onTap: widget.onMyWishlist,
          ),

          _profileOption(
            icon: Icons.edit_outlined,
            title: 'Edit Profile',
            subtitle: _isSaving
                ? 'Saving...'
                : 'Update your name and email',
            onTap: _isSaving ? () {} : _editProfile,
          ),

          _profileOption(
            icon: Icons.logout,
            title: 'Logout',
            subtitle: 'Sign out from your account',
            onTap: widget.onLogout,
          ),
        ],
      ),
    );
  }

  Widget _profileOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: profilePurple, size: 28),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}

// Edit Profile ka dialog: naam, email aur (email badalne par) current password.
class _EditProfileDialog extends StatefulWidget {
  final String initialName;
  final String initialEmail;

  const _EditProfileDialog({
    required this.initialName,
    required this.initialEmail,
  });

  @override
  State<_EditProfileDialog> createState() => _EditProfileDialogState();
}

class _EditProfileDialogState extends State<_EditProfileDialog> {
  final formKey = GlobalKey<FormState>();

  late final TextEditingController nameController;
  late final TextEditingController emailController;
  final TextEditingController passwordController = TextEditingController();

  bool hidePassword = true;

  bool get emailChanged =>
      emailController.text.trim().toLowerCase() !=
          widget.initialEmail.toLowerCase();

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.initialName);
    emailController = TextEditingController(text: widget.initialEmail);
    emailController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void save() {
    if (!formKey.currentState!.validate()) return;

    Navigator.pop(context, {
      'name': nameController.text.trim(),
      'email': emailController.text.trim(),
      'password': passwordController.text,
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit Profile'),
      content: SingleChildScrollView(
        child: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: nameController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  prefixIcon: Icon(Icons.person_outline),
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Name cannot be empty'
                    : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  prefixIcon: Icon(Icons.email_outlined),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final text = value?.trim() ?? '';

                  if (text.isEmpty) return 'Email cannot be empty';

                  final valid =
                  RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(text);

                  return valid ? null : 'Enter a valid email address';
                },
              ),
              if (emailChanged) ...[
                const SizedBox(height: 14),
                TextFormField(
                  controller: passwordController,
                  obscureText: hidePassword,
                  decoration: InputDecoration(
                    labelText: 'Current Password',
                    prefixIcon: const Icon(Icons.lock_outline),
                    border: const OutlineInputBorder(),
                    suffixIcon: IconButton(
                      onPressed: () =>
                          setState(() => hidePassword = !hidePassword),
                      icon: Icon(
                        hidePassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                      ),
                    ),
                  ),
                  validator: (value) => value == null || value.isEmpty
                      ? 'Enter your current password'
                      : null,
                ),
                const SizedBox(height: 8),
                const Text(
                  'A verification link will be sent to the new email. '
                      'Your email changes after you open that link.',
                  style: TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: save,
          child: const Text('Save'),
        ),
      ],
    );
  }
}