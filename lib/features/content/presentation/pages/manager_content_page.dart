import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tour/features/content/presentation/manager/content_bloc.dart';
import 'package:tour/features/content/presentation/widgets/item_content_manager.dart';

class ManagerContentPage extends StatefulWidget {
  const ManagerContentPage({super.key});

  @override
  State<ManagerContentPage> createState() => _ManagerContentPageState();
}

class _ManagerContentPageState extends State<ManagerContentPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Manage Content"),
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
                        return ItemContentManager(
                            listContent: state.allContents, index: i);
                      }
                    });
            // }
          }),
    );
  }
}
