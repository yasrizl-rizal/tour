import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tour/core/common/widgets/global_button.dart';
import 'package:tour/core/common/widgets/global_form_field.dart';
import 'package:tour/features/content/domain/usecase/add_content_usecase.dart';
import 'package:tour/features/content/presentation/manager/content_bloc.dart';

class AddContentPage extends StatefulWidget {
  final File image;
  const AddContentPage({super.key, required this.image});

  @override
  State<AddContentPage> createState() => _AddContentPageState();
}

class _AddContentPageState extends State<AddContentPage> {
  TextEditingController titleController = TextEditingController();
  TextEditingController imageController = TextEditingController();
  TextEditingController locationController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: BlocConsumer<ContentBloc, ContentState>(
            listener: (context, state) {
              if (state is ContentError) {
                // showSnackBar(context, state.message.message);
              } else if (state is ContentLoaded) {
                Navigator.pop(context);
              }
            },
            builder: (context, state) {
              if (state is ContentLoading) {
                return CircularProgressIndicator();
              }

              return Form(
                key: formKey,
                child: Column(
                  children: [
                    Image.file(widget.image),
                    GlobalFormField(
                      hintText: 'Title',
                      controller: titleController,
                    ),
                    const SizedBox(height: 15),
                    GlobalFormField(
                      hintText: 'Location',
                      controller: locationController,
                    ),
                    SizedBox(height: 20),
                    GlobalFormField(
                      hintText: 'Description',
                      controller: descriptionController,
                      multiline: true,
                    ),
                    const SizedBox(height: 15),
                    SizedBox(height: 20),
                    GlobalButton(
                      buttonText: 'Add Content',
                      isLoading: (state is ContentLoading),
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          context.read<ContentBloc>().add(
                                AddContentEvent(
                                    params: AddContentParams(
                                        image: widget.image.path,
                                        title: titleController.text.trim(),
                                        location:
                                            locationController.text.trim(),
                                        description:
                                            descriptionController.text.trim(),
                                        date: DateTime.now(),
                                        isArchive: 0)),
                              );
                        }
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
