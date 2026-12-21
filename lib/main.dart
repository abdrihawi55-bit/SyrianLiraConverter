
import 'package:flutter/material.dart';

void main() {
  runApp(const SyrianLiraApp());
}

class SyrianLiraApp extends StatelessWidget {
  const SyrianLiraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'محول الليرة السورية',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF087A50),
        ),
      ),
      home: const ConverterScreen(),
    );
  }
}

class ConverterScreen extends StatefulWidget {
  const ConverterScreen({super.key});

  @override
  State<ConverterScreen> createState() =>
      _ConverterScreenState();
}

class _ConverterScreenState extends State<ConverterScreen> {
  final amountController = TextEditingController(text: '100');
  final rateController = TextEditingController();

  String city = 'حلب';
  String direction = 'دولار إلى ليرة';
  String rateType = 'سعر المبيع';
  String currencyUnit = 'الليرة السورية الجديدة';

  double get result {
    final amount = double.tryParse(amountController.text) ?? 0;
    final rate = double.tryParse(rateController.text) ?? 0;

    if (direction == 'دولار إلى ليرة') {
      return amount * rate;
    }
    return rate > 0 ? amount / rate : 0;
  }

  @override
  void dispose() {
    amountController.dispose();
    rateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF4F7F5),
        appBar: AppBar(
          backgroundColor: const Color(0xFF087A50),
          foregroundColor: Colors.white,
          centerTitle: true,
          title: const Text('محول الليرة السورية'),
        ),
        body: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            const Text(
              'أهلاً بك 👋',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 18),
            Card(
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text('اختر المدينة'),
                    DropdownButton<String>(
                      isExpanded: true,
                      value: city,
                      items: [
                        'حلب', 'دمشق', 'حمص', 'حماة',
                        'إدلب', 'الحسكة', 'السعر العام'
                      ].map((v) => DropdownMenuItem(
                        value: v,
                        child: Text(v),
                      )).toList(),
                      onChanged: (v) => setState(() => city = v!),
                    ),
                    const SizedBox(height: 12),
                    const Text('اتجاه التحويل'),
                    DropdownButton<String>(
                      isExpanded: true,
                      value: direction,
                      items: [
                        'دولار إلى ليرة',
                        'ليرة إلى دولار',
                      ].map((v) => DropdownMenuItem(
                        value: v,
                        child: Text(v),
                      )).toList(),
                      onChanged: (v) => setState(() => direction = v!),
                    ),
                    const SizedBox(height: 12),
                    const Text('نوع السعر'),
                    DropdownButton<String>(
                      isExpanded: true,
                      value: rateType,
                      items: [
                        'سعر الشراء',
                        'سعر المبيع',
                      ].map((v) => DropdownMenuItem(
                        value: v,
                        child: Text(v),
                      )).toList(),
                      onChanged: (v) => setState(() => rateType = v!),
                    ),
                    const SizedBox(height: 12),
                    const Text('وحدة الليرة'),
                    DropdownButton<String>(
                      isExpanded: true,
                      value: currencyUnit,
                      items: [
                        'الليرة السورية الجديدة',
                        'الليرة السورية القديمة',
                      ].map((v) => DropdownMenuItem(
                        value: v,
                        child: Text(v),
                      )).toList(),
                      onChanged: (v) => setState(() => currencyUnit = v!),
                    ),
                    const SizedBox(height: 18),
                    const Text('المبلغ'),
                    TextField(
                      controller: amountController,
                      keyboardType: TextInputType.number,
                      textDirection: TextDirection.ltr,
                      decoration: const InputDecoration(
                        hintText: 'أدخل المبلغ',
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: 15),
                    const Text('سعر الصرف'),
                    TextField(
                      controller: rateController,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      textDirection: TextDirection.ltr,
                      decoration: const InputDecoration(
                        hintText: 'أدخل السعر يدوياً مؤقتاً',
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE5F4EC),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Column(
                        children: [
                          const Text('نتيجة التحويل'),
                          const SizedBox(height: 10),
                          Text(
                            result.toStringAsFixed(2),
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF087A50),
                            ),
                          ),
                          Text(currencyUnit),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'الأسعار المباشرة ستضاف في المرحلة التالية.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
