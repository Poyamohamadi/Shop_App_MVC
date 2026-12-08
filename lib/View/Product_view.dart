import 'package:flutter/material.dart';
import 'package:my_app/Model/Product_Model.dart';

class ProductPage extends StatelessWidget {
  final ProductModel productModel;
  const ProductPage({super.key, required this.productModel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Text(
          productModel.title ?? "",
          // textScaler: TextScaler.linear(2), // اگر اندازه فونت خیلی بزرگ است، این را کمتر کنید یا حذف کنید
          overflow: TextOverflow.fade,
          maxLines: 1,
        ),
        titleTextStyle: const TextStyle(color: Colors.white, fontSize: 18),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back, color: Colors.white, size: 30),
        ),
      ),
      // استفاده از SingleChildScrollView برای جلوگیری از خطای Overflow در موبایل
      body: SingleChildScrollView(
        child: Column(
          children: [
            // بخش تصویر محصول
            Container(
              height: 350, // ارتفاع ثابت (در صورت نیاز کم کنید)
              width: double.infinity, // عرض کامل صفحه
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(70),
                ),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.purple, Colors.blue],
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(30),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      colors: [Colors.white, Colors.white.withAlpha(0)],
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: Image.network(
                      productModel.image ?? "",
                      errorBuilder: (context, error, stackTrace) {
                        return const Text("No Image");
                      },
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // دکمه خرید (اصلاح شد)
            SizedBox(
              width: 300,
              height: 60, // ارتفاع مشخص برای دکمه
              child: FilledButton(
                onPressed: () {},
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.purple,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: const Text(
                  "BUY",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // بخش توضیحات و قیمت (اصلاح شد)
            Container(
              height: 350, // ارتفاع ثابت را حذف کردیم تا محتوا هرچقدر نیاز است فضا بگیرد
              width: double.infinity,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
                gradient: LinearGradient(
                  end: Alignment.topCenter,
                  begin: Alignment.bottomCenter,
                  colors: [Colors.purple, Colors.blue],
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    // کانتینر توضیحات
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(30),
                          bottom: Radius.circular(20),
                        ),
                        color: Colors.white,
                      ),
                      child: Text(
                        productModel.description ?? "",
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                    const SizedBox(height: 16),
                    // بخش قیمت و امتیاز
                    Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(5),
                          ),
                          padding: const EdgeInsets.all(6),
                          child: Text(
                            "${productModel.price ?? ""}",
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        const Text(
                          " \$",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Spacer(),
                        // بخش امتیاز (اصلاح شد: Expanded حذف شد)
                        Container(
                          height: 27,
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text("${productModel.rating!.rate ?? ""}"),
                              const SizedBox(width: 4),
                              const Icon(
                                Icons.star_rounded,
                                color: Colors.amber,
                                size: 20,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 5),
                        // بخش تعداد کاربران (اصلاح شد: Expanded حذف شد)
                        Container(
                          height: 27,
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text("${productModel.rating!.count ?? ""}"),
                              const SizedBox(width: 4),
                              const Icon(Icons.person, size: 20),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
