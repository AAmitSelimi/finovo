import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/widgets/components.dart';
import 'account_service.dart';

final _emailRe = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
bool isValidEmail(String v) => _emailRe.hasMatch(v.trim());

/// Account & sync. Without Supabase credentials the screen says so plainly
/// instead of showing a sign-in form that cannot work.
class AccountScreen extends ConsumerWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final service = ref.watch(accountServiceProvider);
    if (service == null) {
      return SirajPage(title: l.accountTitle, showBack: true, children: [
        SirajCard(
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.cloud_off_outlined, color: context.siraj.textSecondary),
            const SizedBox(width: SirajSpace.m),
            Expanded(child: Text(l.accountNotConfigured)),
          ]),
        ),
      ]);
    }
    final user = ref.watch(authUserProvider).value;
    return SirajPage(
      title: l.accountTitle,
      showBack: true,
      children: [user == null ? _SignInForm(service: service) : _SignedIn(service: service, email: user.email ?? '')],
    );
  }
}

class _SignInForm extends StatefulWidget {
  const _SignInForm({required this.service});
  final AccountService service;
  @override
  State<_SignInForm> createState() => _SignInFormState();
}

class _SignInFormState extends State<_SignInForm> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _busy = false;
  String? _message;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _run(bool signUp) async {
    if (!_form.currentState!.validate()) return;
    final l = context.l10n;
    setState(() {
      _busy = true;
      _message = null;
    });
    try {
      if (signUp) {
        final needsConfirm = await widget.service.signUp(_email.text, _password.text);
        if (needsConfirm) _message = l.signUpConfirm;
      } else {
        await widget.service.signIn(_email.text, _password.text);
      }
    } on Exception catch (e) {
      _message = l.actionFailed(_errorText(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return SirajCard(
      child: Form(
        key: _form,
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(l.accountSignedOutBody),
          const SizedBox(height: SirajSpace.l),
          TextFormField(
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            autofillHints: const [AutofillHints.email],
            decoration: InputDecoration(labelText: l.email, border: const OutlineInputBorder()),
            validator: (v) => isValidEmail(v ?? '') ? null : l.invalidEmail,
          ),
          const SizedBox(height: SirajSpace.m),
          TextFormField(
            controller: _password,
            obscureText: true,
            autofillHints: const [AutofillHints.password],
            decoration: InputDecoration(labelText: l.password, border: const OutlineInputBorder()),
            validator: (v) => (v ?? '').length >= 8 ? null : l.passwordTooShort,
          ),
          if (_message != null) ...[
            const SizedBox(height: SirajSpace.m),
            Text(_message!, style: TextStyle(color: context.siraj.primary)),
          ],
          const SizedBox(height: SirajSpace.l),
          FilledButton(onPressed: _busy ? null : () => _run(false), child: Text(l.signIn)),
          const SizedBox(height: SirajSpace.s),
          OutlinedButton(onPressed: _busy ? null : () => _run(true), child: Text(l.signUp)),
        ]),
      ),
    );
  }
}

String _errorText(Object e) {
  final s = e.toString();
  final m = RegExp(r'message: ([^,)]+)').firstMatch(s);
  return m?.group(1) ?? s;
}

class _SignedIn extends ConsumerStatefulWidget {
  const _SignedIn({required this.service, required this.email});
  final AccountService service;
  final String email;
  @override
  ConsumerState<_SignedIn> createState() => _SignedInState();
}

class _SignedInState extends ConsumerState<_SignedIn> {
  bool _busy = false;
  String? _message;

  Future<void> _guard(Future<String?> Function() action) async {
    setState(() {
      _busy = true;
      _message = null;
    });
    try {
      _message = await action();
    } on Exception catch (e) {
      if (mounted) _message = context.l10n.actionFailed(_errorText(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _export() => _guard(() async {
        final data = await widget.service.exportCloudData();
        final json = const JsonEncoder.withIndent('  ').convert(data);
        if (!mounted) return null;
        final l = context.l10n;
        await showDialog<void>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(l.exportCloudData),
            content: SizedBox(
              width: 520,
              height: 360,
              child: SingleChildScrollView(child: SelectableText(json, style: const TextStyle(fontFamily: 'monospace', fontSize: 12))),
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.close)),
              FilledButton.icon(
                onPressed: () async {
                  await Clipboard.setData(ClipboardData(text: json));
                  if (ctx.mounted) Navigator.pop(ctx);
                },
                icon: const Icon(Icons.copy),
                label: Text(l.copy),
              ),
            ],
          ),
        );
        return null;
      });

  Future<void> _delete() async {
    final l = context.l10n;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.deleteAccount),
        content: Text('${l.deleteAccountBody}\n\n${l.proAccountDeleteWarning}'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Theme.of(ctx).colorScheme.error),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.delete),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await _guard(() async {
      await widget.service.deleteAccount();
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.accountDeleted)));
      return null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = context.siraj;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      SirajCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            Icon(Icons.cloud_done_outlined, color: t.primary),
            const SizedBox(width: SirajSpace.m),
            Expanded(child: Text(l.signedInAs(widget.email), style: Theme.of(context).textTheme.titleMedium)),
          ]),
          const SizedBox(height: SirajSpace.m),
          Text(l.syncScopeNote, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: SirajSpace.l),
          FilledButton.icon(
            onPressed: _busy
                ? null
                : () => _guard(() async {
                      final r = await widget.service.syncNow();
                      return l.syncDone(r.bookmarks, r.favorites, r.tasbih);
                    }),
            icon: _busy
                ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                : const Icon(Icons.sync),
            label: Text(l.syncNow),
          ),
          if (_message != null) ...[
            const SizedBox(height: SirajSpace.m),
            Text(_message!),
          ],
        ]),
      ),
      const SizedBox(height: SirajSpace.l),
      SirajCard(
        padding: EdgeInsets.zero,
        child: Column(children: [
          ListTile(leading: const Icon(Icons.download_outlined), title: Text(l.exportCloudData), onTap: _busy ? null : _export),
          ListTile(
            leading: const Icon(Icons.logout),
            title: Text(l.signOut),
            onTap: _busy ? null : () => _guard(() async {
                  await widget.service.signOut();
                  return null;
                }),
          ),
          ListTile(
            leading: Icon(Icons.delete_forever_outlined, color: Theme.of(context).colorScheme.error),
            title: Text(l.deleteAccount, style: TextStyle(color: Theme.of(context).colorScheme.error)),
            onTap: _busy ? null : _delete,
          ),
        ]),
      ),
    ]);
  }
}
