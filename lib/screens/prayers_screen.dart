import 'package:flutter/material.dart';
import '../helpers/notifications_helper.dart'; // استدعاء الملف

class PrayersScreen extends StatelessWidget {
  const PrayersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("أوقات الصلاة"),
        centerTitle: true,
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            // إرسال إشعار فوري للتجربة
            await showNotification(
              title: "تجربة الأذان",
              body: "تم إرسال إشعار الأذان بنجاح",
            );

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("تم إرسال إشعار فوري للتجربة ✅"),
              ),
            );
          },
          child: const Text("إرسال إشعار فوري"),
        ),
      ),
    );
  }
}