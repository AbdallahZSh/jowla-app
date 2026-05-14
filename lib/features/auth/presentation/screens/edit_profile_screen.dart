import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    // جلب الاسم الحالي ووضعه في الحقل عند فتح الشاشة
    final state = context.read<AuthBloc>().state;
    String currentName = '';
    if (state is AuthAuthenticated) {
      currentName = state.user.username;
    }
    _nameController = TextEditingController(text: currentName);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تعديل الملف الشخصي')),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthAuthenticated) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('تم تحديث الاسم بنجاح')),
            );
            Navigator.pop(context); // العودة بعد النجاح
          }
        },
        builder: (context, state) {
          if (state is AuthLoading) return const Center(child: CircularProgressIndicator());

          if (state is AuthAuthenticated) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  // عرض الإيميل (للقراءة فقط)
                  ListTile(
                    title: const Text("البريد الإلكتروني"),
                    subtitle: Text(state.user.email),
                    leading: const Icon(Icons.email),
                  ),
                  const Divider(),
                  TextField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: 'اسم المستخدم الجديد',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      context.read<AuthBloc>().add(
                        UpdateProfileRequested(_nameController.text),
                      );
                    },
                    child: const Text('حفظ التغييرات'),
                  ),
                ],
              ),
            );
          }
          return const Center(child: Text("يرجى تسجيل الدخول أولاً"));
        },
      ),
    );
  }
}