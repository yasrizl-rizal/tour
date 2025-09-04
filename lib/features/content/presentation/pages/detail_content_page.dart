import 'dart:io';

import 'package:flutter/material.dart';
import 'package:tour/core/themes/text_manager.dart';
import 'package:tour/core/utils/utils_date.dart';
import 'package:tour/features/content/domain/entity/content_entity.dart';

class DetailContentPage extends StatefulWidget {
  final ContentEntity content;
  const DetailContentPage({super.key, required this.content});

  @override
  State<DetailContentPage> createState() => _DetailContentPageState();
}

class _DetailContentPageState extends State<DetailContentPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.content.title ?? ""),
      ),
      body: SingleChildScrollView(
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          // padding: EdgeInsets.symmetric(horizontal: 3, vertical: 3),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.file(
                File(widget.content.image ?? ""),
                width: MediaQuery.of(context).size.width - 20,
                alignment: Alignment.center,
              ),
              Text(
                widget.content.title ?? "",
                style: TextManager.textStyle.titleLarge,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.content.location ?? "",
                    style: TextManager.textStyle.titleSmall,
                  ),
                  Text(
                    UtilsDate()
                        .dateToHumanable(widget.content.date ?? DateTime.now()),
                    style: TextManager.textStyle.titleSmall,
                  ),
                ],
              ),
              Text(
                widget.content.description ?? "",
                style: TextManager.textStyle.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
