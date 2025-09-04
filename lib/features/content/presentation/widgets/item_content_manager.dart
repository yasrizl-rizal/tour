import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tour/core/themes/text_manager.dart';
import 'package:tour/core/utils/utils_date.dart';
import 'package:tour/features/content/domain/entity/content_entity.dart';
import 'package:tour/features/content/presentation/manager/content_bloc.dart';
import 'package:tour/features/content/presentation/pages/edit_content_page.dart';

class ItemContentManager extends StatelessWidget {
  final List<ContentEntity> listContent;
  final int index;
  const ItemContentManager(
      {super.key, required this.listContent, required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 5, vertical: 3),
      padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8), color: Colors.green.shade700),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.end, children: [
            PopupMenuButton<String>(
                onSelected: (String result) {
                  print("object${result}");
                  switch (result) {
                    case "edit":
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => EditContentPage(
                                  content: listContent[index])));
                      break;
                    case "archive":
                      BlocProvider.of<ContentBloc>(context).add(
                          ArchiveContentEvent(id: listContent[index].id ?? 0));
                      break;
                    case "unarchive":
                      BlocProvider.of<ContentBloc>(context).add(
                          UnarchiveContentEvent(
                              id: listContent[index].id ?? 0));
                      break;
                    case "delete":
                      BlocProvider.of<ContentBloc>(context).add(
                          DeleteContentEvent(id: listContent[index].id ?? 0));
                      break;
                    default:
                  }

                  // Handle selected item
                  print('Selected: $result');
                },
                itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                      PopupMenuItem<String>(
                        value: 'edit',
                        child: Text('Edit'),
                      ),
                      PopupMenuItem<String>(
                        value: (listContent[index].isArchive == 1)
                            ? 'unarchive'
                            : 'archive',
                        child: (listContent[index].isArchive == 1)
                            ? Text("Unarchive")
                            : Text("Archive"),
                      ),
                      PopupMenuItem<String>(
                        value: 'delete',
                        child: Text('Delete'),
                      ),
                    ],
                child: Icon(
                  Icons.more_vert,
                  size: 25,
                )),
          ]),
          SizedBox(
            height: 5,
          ),
          Opacity(
            opacity: listContent[index].isArchive == 1 ? 0.3 : 1.0,
            child: SizedBox(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.file(
                    File(listContent[index].image ?? ""),
                    width: MediaQuery.of(context).size.width - 20,
                    height: 190,
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                  ),
                  Text(
                    listContent[index].title ?? "",
                    style: TextManager.textStyle.titleLarge
                        ?.copyWith(color: Colors.white),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        listContent[index].location ?? "",
                        style: TextManager.textStyle.titleSmall
                            ?.copyWith(color: Colors.white),
                      ),
                      Text(
                        UtilsDate().dateToHumanable(
                            listContent[index].date ?? DateTime.now()),
                        style: TextManager.textStyle.titleSmall
                            ?.copyWith(color: Colors.white),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
