import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tour/core/common/widgets/global_button.dart';
import 'package:tour/core/common/widgets/global_form_field.dart';
import 'package:tour/features/content/domain/entity/content_entity.dart';
import 'package:tour/features/content/domain/usecase/update_content_usecase.dart';
import 'package:tour/features/content/presentation/manager/content_bloc.dart';

class EditContentPage extends StatefulWidget {
  final ContentEntity content;
  const EditContentPage({super.key, required this.content});

  @override
  State<EditContentPage> createState() => _EditContentPageState();
}

class _EditContentPageState extends State<EditContentPage> {
  TextEditingController titleController = TextEditingController();
  TextEditingController locationController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    titleController.text = widget.content.title ?? "";
    locationController.text = widget.content.location ?? "";
    descriptionController.text = widget.content.description ?? "";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Edit Content"),
      ),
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
                      buttonText: 'Update Content',
                      isLoading: (state is ContentLoading),
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          context.read<ContentBloc>().add(
                                UpdateContentEvent(
                                    params: UpdateContentParams(
                                        id: widget.content.id,
                                        image: widget.content.image,
                                        title: titleController.text.trim(),
                                        location:
                                            locationController.text.trim(),
                                        description:
                                            descriptionController.text.trim(),
                                        date: widget.content.date,
                                        isArchive: widget.content.isArchive)),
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
