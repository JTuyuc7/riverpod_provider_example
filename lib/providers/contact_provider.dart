import 'dart:async';

import 'package:contact_riverpod/db/db_helper.dart';
import 'package:contact_riverpod/models/contact_model.dart';
import 'package:contact_riverpod/pages/contact_list_page.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final dbProvider = Provider<DbHelper>((ref) => DbHelper());

final contactListProvider =
    AsyncNotifierProvider.autoDispose<ContactList, List<ContactModel>>(
  ContactList.new,
);

class ContactList extends AsyncNotifier<List<ContactModel>> {
  @override
  FutureOr<List<ContactModel>> build() async {
    final index = ref.watch(indexProvider);
    if (index == 0) {
      return ref.watch(dbProvider).getAllContacts();
    } else {
      return ref.watch(dbProvider).getAllFavoriteContacts();
    }
    // return ref.watch(dbProvider).getAllContacts();
  }

  Future<void> addContact(ContactModel contact) async {
    await ref.read(dbProvider).insertContact(contact);
    ref.invalidateSelf();
    await future;
  }

  Future<void> deleteContact(int id) async {
    await ref.read(dbProvider).deleteContact(id);
    ref.invalidateSelf();
    await future;
  }

  Future<void> toggleFavorite(ContactModel contact) async {
    await ref.read(dbProvider).updateContactSingleColumn(
        contact.id!, {tblContactColFavorite: contact.favorite ? 0 : 1});
    ref.invalidateSelf();
    await future;
  }
}
