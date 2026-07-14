import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/user.dart';
import '../providers/user_provider.dart';
import '../utils/avatar_list.dart';
import '../widgets/user_item.dart';
import 'user_detail_screen.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {


final _formKey = GlobalKey<FormState>();

final _nameController = TextEditingController();

final _emailController = TextEditingController();

String? selectedAvatar;

bool isEditing = false;

int? editingId;
@override
void dispose() {
  _nameController.dispose();
  _emailController.dispose();
  super.dispose();
}
void resetForm() {
  _nameController.clear();
  _emailController.clear();

  selectedAvatar = null;

  editingId = null;

  isEditing = false;

  setState(() {});
}
Future<void> saveUser() async {

  if (!_formKey.currentState!.validate()) {
    return;
  }

  if (selectedAvatar == null) {

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Please choose avatar"),
      ),
    );

    return;
  }

  final user = User(
    id: editingId,
    fullName: _nameController.text.trim(),
    email: _emailController.text.trim(),
    avatar: selectedAvatar!,
  );

  if (isEditing) {

    await ref.read(userProvider.notifier).updateUser(user);

  } else {

    await ref.read(userProvider.notifier).addUser(user);

  }

  resetForm();
}
void editUser(User user) {

  setState(() {

    editingId = user.id;

    isEditing = true;

    _nameController.text = user.fullName;

    _emailController.text = user.email;

    selectedAvatar = user.avatar;

  });

}
Future<void> deleteUser(User user) async {

  final result = await showDialog<bool>(
    context: context,
    builder: (_) => AlertDialog(
      title: const Text("Delete"),
      content: const Text("Delete this user?"),
      actions: [

        TextButton(
          onPressed: () {
            Navigator.pop(context, false);
          },
          child: const Text("Cancel"),
        ),

        ElevatedButton(
          onPressed: () {
            Navigator.pop(context, true);
          },
          child: const Text("OK"),
        )

      ],
    ),
  );

  if (result == true) {

    await ref.read(userProvider.notifier)
        .deleteUser(user.id!);

  }

}
@override
Widget build(BuildContext context) {
  final state = ref.watch(userProvider);

  return Scaffold(
    appBar: AppBar(
      title: const Text("User Manager"),
      centerTitle: true,
    ),
    body: state.isLoading
        ? const Center(
      child: CircularProgressIndicator(),
    )
        : Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: "Full Name",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null ||
                        value.trim().isEmpty) {
                      return "Full name is required";
                    }

                    if (value.trim().length < 2) {
                      return "Minimum 2 characters";
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 15),

                TextFormField(
                  controller: _emailController,
                  decoration: const InputDecoration(
                    labelText: "Email",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null ||
                        value.isEmpty) {
                      return "Email is required";
                    }

                    final regex = RegExp(
                      r'^[^@]+@[^@]+\.[^@]+$',
                    );

                    if (!regex.hasMatch(value)) {
                      return "Invalid email";
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 15),

                DropdownButtonFormField<String>(
                  value: selectedAvatar,
                  decoration: const InputDecoration(
                    labelText: "Avatar",
                    border: OutlineInputBorder(),
                  ),
                  items: avatars.map((avatar) {
                    return DropdownMenuItem(
                      value: avatar,
                      child: Text(
                        avatar.split("/").last,
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedAvatar = value;
                    });
                  },
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: saveUser,
                    child: Text(
                      isEditing
                          ? "UPDATE USER"
                          : "ADD USER",
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isTablet =
                    constraints.maxWidth >= 600;

                if (isTablet) {
                  return GridView.builder(
                    itemCount: state.users.length,
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 3,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                    ),
                    itemBuilder: (context, index) {
                      final user = state.users[index];

                      return UserItem(
                        user: user,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  UserDetailScreen(
                                    user: user,
                                  ),
                            ),
                          );
                        },
                        onEdit: () {
                          editUser(user);
                        },
                        onDelete: () {
                          deleteUser(user);
                        },
                      );
                    },
                  );
                }

                return ListView.builder(
                  itemCount: state.users.length,
                  itemBuilder: (context, index) {
                    final user = state.users[index];

                    return UserItem(
                      user: user,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                UserDetailScreen(
                                  user: user,
                                ),
                          ),
                        );
                      },
                      onEdit: () {
                        editUser(user);
                      },
                      onDelete: () {
                        deleteUser(user);
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    ),
  );
}
}