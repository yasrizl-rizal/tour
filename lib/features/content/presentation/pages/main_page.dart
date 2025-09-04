import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:tour/core/themes/color_manager.dart';
import 'package:tour/features/content/presentation/manager/content_bloc.dart';
import 'package:tour/features/content/presentation/pages/add_content_page.dart';
import 'package:tour/features/content/presentation/pages/manager_content_page.dart';
import 'package:tour/features/content/presentation/widgets/item_content.dart';
import 'package:path/path.dart' as path;

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.backgroundColor,
      floatingActionButton: FloatingActionButton(
        backgroundColor: ColorManager.greeColor,
        onPressed: () {
          show();
        },
        child: Icon(
          Icons.add,
          size: 30,
          weight: 3.0,
          color: Colors.white,
        ),
      ),
      appBar: AppBar(
        actions: [
          IconButton(
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => ManagerContentPage()));
              },
              icon: Icon(Icons.settings))
        ],
      ),
      body: BlocBuilder<ContentBloc, ContentState>(
          bloc: context.read<ContentBloc>()..add(GetAllContentsEvent()),
          builder: (BuildContext c, ContentState state) {
            if (state is ContentLoading) {
              return Center(child: CircularProgressIndicator());
            }

            // else if (state is ContentLoaded || state is ContentLoadingMore) {
            return state.allContents.isEmpty
                ? Text("NO Data")
                : ListView.builder(
                    itemCount: state.allContents.length,
                    itemBuilder: (context, i) {
                      if (i >= state.allContents.length) {
                        return Center(
                          child: CircularProgressIndicator(),
                        );
                      } else {
                        return ItemContent(
                            listContent: state.allContents, index: i);
                      }
                    });
            // }
          }),
    );
  }

  Future<void> saveImageToDatabase(ImageSource image) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: image);

    if (pickedFile != null) {
      // Get the app's document directory
      final appDir = await getApplicationDocumentsDirectory();
      final localPath = appDir.path;
      final fileName = path.basename(pickedFile.path);
      final localImage =
          await File(pickedFile.path).copy('$localPath/$fileName');

      if (localImage != null) {
        Navigator.push(
            this.context,
            MaterialPageRoute(
                builder: (context) => AddContentPage(image: localImage)));
      }

      // Insert the image path into the database
      // final dbHelper = DatabaseHelper();
      // await dbHelper.insertImage(localImage.path);

      debugPrint('Image saved to: ${localImage.path}');
    }
  }

  void show() {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return SizedBox(
          height: 120, // Set your desired height
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                TextButton(onPressed: (){
saveImageToDatabase(ImageSource.gallery).then((v){
  Navigator.pop(context);
});

Navigator.pop(context);
                }, 
                
                style: TextButton.styleFrom(
                  backgroundColor: ColorManager.greeColor
                ),
                child: Text("Gallery",style: TextStyle(
                  color: Colors.white
                ),)),
                 TextButton(onPressed: (){
saveImageToDatabase(ImageSource.camera).then((v){
  Navigator.pop(context);
});
                }, child: Text("Camera"))
              ],
            ),
          ),
        );
      },
    );
  }
}
