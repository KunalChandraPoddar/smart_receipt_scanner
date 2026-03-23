import 'package:get/get.dart';
import 'package:smart_receipt_scanner/app/routes/app_routes.dart';
import 'package:smart_receipt_scanner/modules/export/export_controller.dart';
import 'package:smart_receipt_scanner/modules/export/export_view.dart';
import 'package:smart_receipt_scanner/modules/history/history_binding.dart';
import 'package:smart_receipt_scanner/modules/history/history_view.dart';
import 'package:smart_receipt_scanner/modules/receipt_detail/detail_binding.dart';
import 'package:smart_receipt_scanner/modules/receipt_detail/detail_view.dart';
import '../../modules/home/home_view.dart';
import '../../modules/home/home_binding.dart';
import '../../modules/scan/scan_view.dart';
import '../../modules/scan/scan_binding.dart';
import '../../modules/preview/preview_view.dart';
import '../../modules/preview/preview_binding.dart';
import '../../modules/process/processing_view.dart';
import '../../modules/process/processing_binding.dart';
import '../../modules/edit/edit_view.dart';
import '../../modules/edit/edit_binding.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),

    GetPage(
      name: AppRoutes.scan,
      page: () => const ScanView(),
      binding: ScanBinding(),
    ),

    GetPage(
      name: AppRoutes.preview,
      page: () => const PreviewView(),
      binding: PreviewBinding(),
    ),

    GetPage(
      name: AppRoutes.process,
      page: () => const ProcessingView(),
      binding: ProcessingBinding(),
    ),

    GetPage(
      name: AppRoutes.edit,
      page: () => const EditView(),
      binding: EditBinding(),
    ),

    GetPage(
      name: AppRoutes.history,
      page: () => const HistoryView(),
      binding: HistoryBinding(),
    ),

    GetPage(
      name: AppRoutes.detail,
      page: () => const DetailView(),
      binding: DetailBinding(),
    ),

    GetPage(
      name: AppRoutes.export,
      page: () => const ExportView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => ExportController());
      }),
    ),
  ];
}
