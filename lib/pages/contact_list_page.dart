import 'package:contact_riverpod/models/contact_model.dart';
import 'package:contact_riverpod/providers/contact_provider.dart';
import 'package:contact_riverpod/widgets/contact_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart' show StateProvider;

import 'new_contact_page.dart';

final indexProvider = StateProvider((ref) => 0);

class ContactListPage extends ConsumerWidget {
  const ContactListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final index = ref.watch(indexProvider);
    final AsyncValue<List<ContactModel>> asyncContact = ref.watch(
        contactListProvider);
    return Scaffold(
        floatingActionButton: FloatingActionButton(
          shape: const CircleBorder(),
          onPressed: () =>
              Navigator.push(context,
                  MaterialPageRoute(
                      builder: (context) => const NewContactPage())),
          child: const Icon(Icons.add),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: BottomAppBar(
          padding: EdgeInsets.zero,
          shape: const CircularNotchedRectangle(),
          notchMargin: 10,
          clipBehavior: Clip.antiAlias,
          child: BottomNavigationBar(
            onTap: (value) {
              ref.read(indexProvider.notifier).update((state) => state = value);
            },
            currentIndex: index,
            backgroundColor: Colors.purple,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.list), label: 'All'),
              BottomNavigationBarItem(
                  icon: Icon(Icons.favorite), label: 'Favorite'),
            ],
          ),
        ),
        appBar: AppBar(
          title: const Text('Contact List'),
        ),
        body: switch(asyncContact) {
          AsyncData(:final value) =>
              ListView.builder(
                  itemCount: value.length,
                  itemBuilder: (context, index) {
                    final contact = value[index];
                    return Dismissible(
                      key: ValueKey(contact.id),
                      direction: DismissDirection.endToStart,
                      onDismissed: (_) {
                        ref.read(contactListProvider.notifier).deleteContact(
                            contact.id!);
                      },
                      child: ContactItem(
                          contactModel: contact, onUpdateButtonClicked: () {
                        ref.read(contactListProvider.notifier).toggleFavorite(
                            contact);
                      }),
                    );
                  }
              ),
          AsyncError(:final error) => Center(child: Text(error.toString())),
          _ => const Center(child: CircularProgressIndicator()),

        }
    );
  }
}
