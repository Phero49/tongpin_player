import 'package:flutter/material.dart';

class LibrarySidePanel extends StatelessWidget {
  const LibrarySidePanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Your library'),
              Row(
                children: <Widget>[
                  ElevatedButton(
                      onPressed: () {},
                      child: Row(
                        children: [Icon(Icons.add), Text("create")],
                      )),
                  IconButton(onPressed: () {}, icon: Icon(Icons.fullscreen))
                ],
              )
            ],
          )
        ],
      ),
    );
  }
}
