import 'dart:io';

import 'package:flutter/material.dart';
import 'package:tour/core/themes/text_manager.dart';
import 'package:tour/core/utils/utils_date.dart';
import 'package:tour/features/content/domain/entity/content_entity.dart';
import 'package:tour/features/content/presentation/pages/detail_content_page.dart';

class ItemContent extends StatelessWidget {
  final List<ContentEntity> listContent;
  final int index;
  const ItemContent(
      {super.key, required this.listContent, required this.index});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) =>
                    DetailContentPage(content: listContent[index])));
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 5, vertical: 3),
        padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: Colors.green.shade700),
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
    );
  }
}
