import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_shop_edituser/providers/item_provider.dart';
import 'package:provider_shop_edituser/providers/user_profile_provider.dart';
import 'package:provider_shop_edituser/screens/edit_item_screen.dart';
import 'package:provider_shop_edituser/screens/edit_user_screen.dart';

class ItemListScreen extends StatelessWidget {
  static const routeName = '/';
  const ItemListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Consumer<UserProfileProvider>(
          builder: (context, userProvider, child) {
            return Text(
              'รายการสินค้า (ผู้ใช้: ${userProvider.username})',
              style: const TextStyle(fontSize: 20),
              
            );
          },
        ),
        actions: [
          Tooltip(
            message: 'แก้ไขชื่อผู้ใช้',
            child: IconButton(
              icon: const Icon(Icons.edit, size: 28,),
              color: Color.fromARGB(255, 0, 0, 0),
              onPressed: () {
                Navigator.of(context).pushNamed(EditUserScreen.routeName);
              },
            ),
          ),
        ],
      ),
      body: Consumer<ItemProvider>(
        builder: (context, itemProvider, child) {
          return ListView.builder(
            itemCount: itemProvider.items.length,
            itemBuilder: (context, ind) {
              final item = itemProvider.items[ind];
              return ListTile(
                title: Text('${item.name}'),
                subtitle: Text('${item.description}'),
                trailing: Text('฿${item.price}'),
                onTap: () {
                  Navigator.of(
                    context,
                  ).pushNamed(EditItemScreen.routeName, arguments: item.id);
                },
              );
            },
          );
        },
      ),
    );
  }
}
