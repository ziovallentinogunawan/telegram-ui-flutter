import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class DrawerScreen extends StatefulWidget {
  @override
  _DrawerScreenState createState() => _DrawerScreenState();
}

class _DrawerScreenState extends State<DrawerScreen> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: <Widget>[
          UserAccountsDrawerHeader(
              accountName: Text("Zio"),
              currentAccountPicture: CircleAvatar(
                backgroundImage:AssetImage("assets/img/goku.jpg")
              ),
              accountEmail: Text("Zio@example.com"),
          ),
          DrawerListTile(
            iconData: Icons.group,
            Title: "NewGroup",
            onTilePressed: () {},
          ),
          DrawerListTile(
            iconData: Icons.lock,
            Title: "New Secret Group",
            onTilePressed: () {},
          ),
          DrawerListTile(
            iconData: Icons.notifications,
            Title: "New Channel Chat",
            onTilePressed: () {},
          ),
          DrawerListTile(
            iconData: Icons.contacts,
            Title: "Contacts",
            onTilePressed: () {},
          ),
          DrawerListTile(
            iconData: Icons.bookmark_border,
            Title: "Saved Message",
            onTilePressed: () {},
          ),
          DrawerListTile(
            iconData: Icons.phone,
            Title: "Calls",
            onTilePressed: () {},
          ),
        ],
      ),
    );
  }
}

class DrawerListTile extends StatelessWidget {
  final IconData iconData;
  final String Title;
  final VoidCallback onTilePressed;

  const DrawerListTile({Key? key,required this.iconData,required this.Title,required this.onTilePressed})
      : super(key: key);
  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTilePressed,
      dense: true,
      leading: Icon(iconData),
      title: Text(Title, style: TextStyle(fontSize: 16)),
    );
  }
}