import 'package:flutter/material.dart';
import 'package:tongpin_player/utils/utils.dart';
import 'package:tongpin_player/widgets/library_side_panel.dart';
import 'package:tongpin_player/widgets/meta_pannel.dart';

class DesktopLayout extends StatelessWidget {
  DesktopLayout({super.key});

  final decoration = BoxDecoration(
      borderRadius: BorderRadius.circular(10), color: Colors.black54);
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        children: [
          //first section things like history playlist liked artists liked songs
          Container(
              width: getWidthPercentage(context, 0.25),
              margin: EdgeInsets.only(top: 10, left: 10, right: 3),
              decoration: decoration,
              child: LibrarySidePanel()),

          Container(
            decoration: decoration,
            margin: EdgeInsets.only(top: 10, left: 4, right: 7),
            width: getWidthPercentage(context, 0.49),
            child:

                //main section things songs, albums list
                Column(
              children: [],
            ),
          ),

          Container(
            color: Colors.black54,
            margin: EdgeInsets.only(top: 10),
            width: getWidthPercentage(context, 0.235),
            child: MetaPanel(
                size: getWidthPercentage(context, 0.235),
                about: About(
                    cardTitle: 'Siren sounds (bonus)',
                    metaType: 'song',
                    cover:
                        "https://i.scdn.co/image/ab67616d00001e027e8ac0e1145f9543812df95c")),
          )
        ],
      ),
    );
  }
}

class MobileLayout extends StatelessWidget {
  const MobileLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
