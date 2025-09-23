import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class InfiniteScrollScreen extends StatefulWidget {
  const InfiniteScrollScreen({super.key});

  static const routeName = 'infinite_scroll_screen';

  @override
  State<InfiniteScrollScreen> createState() => _InfiniteScrollScreenState();
}

class _InfiniteScrollScreenState extends State<InfiniteScrollScreen> {
  List<int> imagesIds = [1, 2, 3, 4, 5];

  final ScrollController scrollController = ScrollController();

  bool isLoading = false;
  bool isMounted = true;

  @override
  void initState() {
    super.initState();
    scrollController.addListener(() {
      if (scrollController.position.pixels + 500 >=
          scrollController.position.maxScrollExtent) {
        loadNextPage();
      }
    });
  }

  @override
  void dispose() {
    isMounted = false;
    scrollController.dispose();
    super.dispose();
  }

  Future loadNextPage() async {
    if (isLoading) return;
    isLoading = true;
    setState(() {});

    await Future.delayed(const Duration(seconds: 2));

    isLoading = false;
    if (!isMounted) return;
    addFiveImages();


    setState(() {
      moveScrollToBottom();
    });
  }


void moveScrollToBottom() {
  if (scrollController.position.pixels + 100 <=
      scrollController.position.maxScrollExtent) return;

      scrollController.animateTo(
        scrollController.position.pixels + 220, 
        duration: const Duration(milliseconds: 300),
        curve: Curves.fastOutSlowIn,
      );
}
Future<void> onRefresh() async {
  isLoading = true;
  setState(() {
    // Update the UI
  });
  await Future.delayed(const Duration(seconds: 4));
  if (!isMounted) return;
  isLoading = false;
  final lastId = imagesIds.last;
  imagesIds.clear();
  imagesIds.add(lastId + 1);
  addFiveImages();
   setState(() {
    // Update the UI
  });
}

  void addFiveImages() {
    final lastId = imagesIds.last;
    imagesIds.addAll([1, 2, 3, 4, 5].map((e) => lastId + e));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        child: RefreshIndicator(
          onRefresh: onRefresh,
          edgeOffset: 10,
          strokeWidth: 2,
          child: ListView.builder(
            controller: scrollController,
            itemCount: imagesIds.length,
            itemBuilder: (context, index) => ListTile(
              title: FadeInImage(
                fit: BoxFit.cover,
                width: double.infinity,
                height: 300,
                placeholder: const AssetImage('assets/images/jar-loading.gif'),
                image: NetworkImage(
                  'https://picsum.photos/id/2${imagesIds[index]}/500/300',
                ),
              ),
            ),
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: isLoading ? null : () => context.pop(),
        child: isLoading
            ? FadeIn(
              child: SpinPerfect(
                  infinite: true,
                  child: Icon(Icons.refresh_outlined),
                ),
            )
            : FadeInRight(child: const Icon(Icons.arrow_back_ios_new_outlined)),
      ),
    );
  }
}
