import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';

import '../../core/constants/strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/app_toast.dart';
import '../../providers/auth_provider.dart';
import '../../providers/favorites_provider.dart';
import '../../providers/notes_provider.dart';

/// Profile screen ("Profil saya") for editing profile, logging out, or deleting account.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _picker = ImagePicker();
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _domicileController;

  @override
  void initState() {
    super.initState();
    final profile = context.read<AuthProvider>().profile;
    _nameController = TextEditingController(text: profile?.fullName ?? '');
    _emailController = TextEditingController(text: profile?.email ?? '');
    _domicileController = TextEditingController(text: profile?.domicile ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _domicileController.dispose();
    super.dispose();
  }

  String? _validateEmail(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return AppStrings.errorEmailRequired;
    final regex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!regex.hasMatch(v)) return AppStrings.errorEmailInvalid;
    return null;
  }

  final _picker = ImagePicker();

ImageProvider? _avatarImage(String? path) {
  if (kIsWeb || path == null || path.isEmpty) return null;
  final file = File(path);
  if (!file.existsSync()) return null;
  return FileImage(file);
}

void _showPicker() {
  final textTheme = Theme.of(context).textTheme;
  showModalBottomSheet<void>(
    context: context,
    builder: (ctx) {
      return SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text(
                AppStrings.imageSourceTitle,
                style: textTheme.titleLarge,
              ),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_rounded),
              title: const Text(AppStrings.galleryLabel),
              onTap: () {
                Navigator.of(ctx).pop();
                _getImage(ImageSource.gallery);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_camera_rounded),
              title: const Text(AppStrings.cameraLabel),
              onTap: () {
                Navigator.of(ctx).pop();
                _getImage(ImageSource.camera);
              },
            ),
          ],
        ),
      );
    },
  );
}

Future<void> _getImage(ImageSource source) async {
  if (kIsWeb) {
    showAppToast(context, AppStrings.imageWebUnsupported);
    return;
  }
  try {
    final picked = await _picker.pickImage(
      source: source,
      maxWidth: 1024,
      imageQuality: 85,
    );
    if (picked == null) return; // pengguna membatalkan

    final dir = await getApplicationDocumentsDirectory();
    final ext = picked.path.contains('.') ? picked.path.split('.').last : 'jpg';
    final savedPath =
        '${dir.path}/profile_${DateTime.now().millisecondsSinceEpoch}.$ext';
    await File(picked.path).copy(savedPath);

    if (!mounted) return;
    await context.read<AuthProvider>().updateProfileImage(savedPath);
    if (!mounted) return;
    showAppToast(context, AppStrings.profilePhotoUpdatedToast);
  } catch (_) {
    if (!mounted) return;
    showAppToast(context, AppStrings.imagePickFailed);
  }
}

  Future<void> _saveProfile() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    await context.read<AuthProvider>().updateProfile(
      fullName: _nameController.text,
      email: _emailController.text,
      domicile: _domicileController.text,
    );
    if (!mounted) return;
    FocusScope.of(context).unfocus();
    showAppToast(context, AppStrings.profileSavedToast);
  }

  Future<void> _logout() async {
    await context.read<AuthProvider>().logout();
    if (!mounted) return;
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  Future<void> _confirmDeleteAccount() async {
    final palette = AppColors.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text(AppStrings.deleteAccountDialogTitle),
          content: const Text(AppStrings.deleteAccountDialogBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text(AppStrings.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              style: FilledButton.styleFrom(
                backgroundColor: palette.danger,
                foregroundColor: palette.onDanger,
              ),
              child: const Text(AppStrings.deleteAccountButton),
            ),
          ],
        );
      },
    );
    if (confirmed != true || !mounted) return;

    context.read<FavoritesProvider>().clear();
    context.read<NotesProvider>().clear();
    await context.read<AuthProvider>().deleteAccount();
    if (!mounted) return;
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  ImageProvider? _avatarImage(String? path) {
    if (kIsWeb || path == null || path.isEmpty) return null;
    final file = File(path);
    if (!file.existsSync()) return null;
    return FileImage(file);
  }

  void _showPicker() {
    final textTheme = Theme.of(context).textTheme;
    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text(
                  AppStrings.imageSourceTitle,
                  style: textTheme.titleLarge,
                ),
              ),
              ListTile(
                leading: const Icon(Icons.photo_library_rounded),
                title: const Text(AppStrings.galleryLabel),
                onTap: () {
                  Navigator.of(ctx).pop();
                  _getImage(ImageSource.gallery);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_camera_rounded),
                title: const Text(AppStrings.cameraLabel),
                onTap: () {
                  Navigator.of(ctx).pop();
                  _getImage(ImageSource.camera);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _getImage(ImageSource source) async {
    if (kIsWeb) {
      showAppToast(context, AppStrings.imageWebUnsupported);
      return;
    }
    try {
      final picked = await _picker.pickImage(
        source: source,
        maxWidth: 1024,
        imageQuality: 85,
      );
      if (picked == null) return;

      final dir = await getApplicationDocumentsDirectory();
      final ext = picked.path.contains('.')
          ? picked.path.split('.').last
          : 'jpg';
      final savedPath =
          '${dir.path}/profile_${DateTime.now().millisecondsSinceEpoch}.$ext';
      await File(picked.path).copy(savedPath);

      if (!mounted) return;
      await context.read<AuthProvider>().updateProfileImage(savedPath);
      if (!mounted) return;
      showAppToast(context, AppStrings.profilePhotoUpdatedToast);
    } catch (_) {
      if (!mounted) return;
      showAppToast(context, AppStrings.imagePickFailed);
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final profile = auth.profile;
    final avatarImage = _avatarImage(auth.profileImagePath);
    final palette = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final auth = context.watch<AuthProvider>();
    final profile = auth.profile;
    final avatarImage = _avatarImage(auth.profileImagePath);

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.profileTitle)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppTheme.cardContainer(
                  context: context,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            CircleAvatar(
                              radius: 36,
                              backgroundColor: palette.alt,
                              foregroundColor: palette.onAlt,
                              backgroundImage: avatarImage,
                              child: avatarImage == null
                                  ? Text(
                                      profile?.initials ?? 'KU',
                                      style: textTheme.titleLarge?.copyWith(
                                        color: palette.onAlt,
                                      ),
                                    )
                                  : null,
                            ),
                            Positioned(
                              right: -4,
                              bottom: -4,
                              child: SizedBox(
                                width: 32,
                                height: 32,
                                child: IconButton.filled(
                                  padding: EdgeInsets.zero,
                                  iconSize: 16,
                                  tooltip: AppStrings.imageSourceTitle,
                                  onPressed: _showPicker,
                                  icon: const Icon(Icons.photo_camera_rounded),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            // ... tetap sama (Halo, nama, email)
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(AppStrings.fullNameLabel, style: textTheme.titleSmall),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _nameController,
                  textCapitalization: TextCapitalization.words,
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return AppStrings.errorNameRequired;
                    }
                    return null;
                  },
                  decoration: const InputDecoration(
                    hintText: AppStrings.fullNameHint,
                    prefixIcon: Icon(Icons.person_outline_rounded),
                  ),
                ),
                const SizedBox(height: 16),
                Text(AppStrings.emailLabel, style: textTheme.titleSmall),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: _validateEmail,
                  decoration: const InputDecoration(
                    hintText: AppStrings.emailHint,
                    prefixIcon: Icon(Icons.mail_outline_rounded),
                  ),
                ),
                const SizedBox(height: 16),
                Text(AppStrings.domicileLabel, style: textTheme.titleSmall),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _domicileController,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(
                    hintText: AppStrings.domicileHint,
                    prefixIcon: Icon(Icons.location_city_outlined),
                  ),
                ),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: _saveProfile,
                  child: const Text(AppStrings.saveChanges),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: _logout,
                  icon: const Icon(Icons.logout_rounded),
                  label: const Text(AppStrings.logoutButton),
                ),
                const SizedBox(height: 28),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: palette.surface,
                    borderRadius: BorderRadius.circular(AppTheme.radiusCard),
                    border: Border.all(color: palette.danger, width: 1.5),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.warning_amber_rounded,
                            color: palette.danger,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            AppStrings.dangerZoneTitle,
                            style: textTheme.titleMedium?.copyWith(
                              color: palette.danger,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        AppStrings.deleteAccountWarning,
                        style: textTheme.bodySmall,
                      ),
                      const SizedBox(height: 14),
                      OutlinedButton(
                        onPressed: _confirmDeleteAccount,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: palette.danger,
                        ),
                        child: const Text(AppStrings.deleteAccountButton),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
