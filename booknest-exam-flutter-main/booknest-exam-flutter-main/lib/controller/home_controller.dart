import 'package:booknest_exam/constant/api_endpoints.dart';
import 'package:booknest_exam/model/book_model.dart';
import 'package:booknest_exam/service/api_service.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final ApiService api = Get.find();

  var books = <BookModel>[].obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchBooks();
  }

  Future<void> fetchBooks() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final data = await api.get(
        ApiEndpoints.books,
        query: {'page': '1', 'limit': '10'},
      );
      final List list = data['books'] ?? [];
      books.value = list.map((b) => BookModel.fromJson(b)).toList();
    } on ApiException catch (e) {
      errorMessage.value = e.message;
    } finally {
      isLoading.value = false;
    }
  }
}
