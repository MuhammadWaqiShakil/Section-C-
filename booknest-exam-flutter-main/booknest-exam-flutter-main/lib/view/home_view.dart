import 'package:booknest_exam/constant/app_assets.dart';
import 'package:booknest_exam/constant/app_colors.dart';
import 'package:booknest_exam/controller/auth_controller.dart';
import 'package:booknest_exam/controller/home_controller.dart';
import 'package:booknest_exam/model/book_model.dart';
import 'package:booknest_exam/view/book_detail_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeView extends StatelessWidget {
  HomeView({super.key});

  final HomeController controller = Get.put(HomeController());

  Widget buildBookCard(BookModel book) {
    return Card(
      color: AppColors.surface,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        onTap: () => Get.to(() => BookDetailView(book: book)),
        contentPadding: const EdgeInsets.all(12),
        leading: Image.network(
          book.coverImage,
          width: 48,
          fit: BoxFit.cover,
          webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
          errorBuilder: (context, error, stackTrace) =>
              Image.asset(AppAssets.coverPlaceholder, width: 48),
        ),
        title: Text(
          book.title,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
        subtitle: Text('${book.author}\n★ ${book.rating.toStringAsFixed(1)}'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hello, ${AuthController.currentUser.value?.name ?? 'Reader'}',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Text(
                'What will you read today?',
                style: TextStyle(fontSize: 13, color: AppColors.textMuted),
              ),
            ],
          ),
        ),
        Expanded(
          child: Obx(() {
            if (controller.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }
            if (controller.errorMessage.value.isNotEmpty) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(controller.errorMessage.value),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: controller.fetchBooks,
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }
            return ListView.builder(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
              itemCount: controller.books.length,
              itemBuilder: (context, index) {
                return buildBookCard(controller.books[index]);
              },
            );
          }),
        ),
      ],
    );
  }
}
