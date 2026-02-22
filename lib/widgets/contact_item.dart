import 'package:flutter/material.dart';

import '../models/contact_model.dart';

class ContactItem extends StatelessWidget {
  const ContactItem({super.key, required this.contactModel, required this.onUpdateButtonClicked,});
  final ContactModel contactModel;
  final VoidCallback onUpdateButtonClicked;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(contactModel.name),
      trailing: IconButton(
        onPressed: onUpdateButtonClicked,
        icon: Icon(contactModel.favorite ? Icons.favorite : Icons.favorite_border),
      ),
    );
  }
}
