import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

const whatsapp = '201140299140';
const gold = Color(0xFFFFC83D);
const bg = Color(0xFF0E1016);
const card = Color(0xFF191C26);

class P {
  final String name, size, cat, emoji;
  final int price;
  const P(this.name, this.size, this.price, this.cat, this.emoji);
  bool get shouaa => name.contains('الشعاع');
}

// أسعار استرشادية (ديسمبر 2026) — عدّلها هنا
const products = [
  P('سكر الشعاع', '1 كجم', 30, 'أساسيات', '🍚'),
  P('أرز الشعاع', '1 كجم', 35, 'أساسيات', '🌾'),
  P('دقيق الشعاع فاخر', '900 جم', 25, 'أساسيات', '🥖'),
  P('عدس الشعاع', '400 جم', 28, 'بقوليات', '🟠'),
  P('فول الشعاع', '400 جم', 25, 'بقوليات', '🫘'),
  P('شعرية الشعاع', '400 جم', 13, 'مكرونة', '🍜'),
  P('مكرونة الشعاع', '400 جم', 13, 'مكرونة', '🍝'),
  P('لسان عصفور الشعاع', '400 جم', 13, 'مكرونة', '🥣'),
  P('لبن جهينة', '1 لتر', 57, 'ألبان', '🥛'),
  P('لبن سائب', '1 كجم', 35, 'ألبان', '🍼'),
  P('جبنة بيضاء', '500 جم', 80, 'ألبان', '🧀'),
  P('جبنة رومي', '250 جم', 85, 'ألبان', '🧀'),
  P('شيبسي', 'كيس عائلي', 15, 'مقرمشات', '🥔'),
  P('بسكويت', 'عبوة', 10, 'مقرمشات', '🍪'),
  P('فشار', 'كيس', 12, 'مقرمشات', '🍿'),
  P('سوداني مقرمش', '100 جم', 20, 'مقرمشات', '🥜'),
  P('تونة قطع', '140 جم', 60, 'معلبات', '🐟'),
  P('صلصة طماطم', '300 جم', 25, 'معلبات', '🥫'),
  P('فول مدمس معلب', '400 جم', 22, 'معلبات', '🥫'),
  P('مربى', '350 جم', 35, 'معلبات', '🍓'),
];

const cats = {
  'الكل': '🛒', 'أساسيات': '🌾', 'بقوليات': '🫘', 'مكرونة': '🍝',
  'ألبان': '🥛', 'مقرمشات': '🍿', 'معلبات': '🥫',
};

final cart = ValueNotifier<Map<P, int>>({});
void change(P p, int d) {
  final m = Map<P, int>.of(cart.value);
  final q = (m[p] ?? 0) + d;
  q > 0 ? m[p] = q : m.remove(p);
  cart.value = m;
}

int get total => cart.value.entries.fold(0, (s, e) => s + e.key.price * e.value);
int get count => cart.value.values.fold(0, (s, q) => s + q);

void main() => runApp(MaterialApp(
      title: 'Dark Store',
      debugShowCheckedModeBanner: false,
      locale: const Locale('ar'),
      supportedLocales: const [Locale('ar')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      theme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(seedColor: gold, brightness: Brightness.dark).copyWith(primary: gold, onPrimary: bg),
        scaffoldBackgroundColor: bg,
      ),
      home: const Home(),
    ));

class Qty extends StatelessWidget {
  final P p;
  const Qty(this.p, {super.key});
  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
        valueListenable: cart,
        builder: (_, m, __) {
          final q = m[p] ?? 0;
          if (q == 0) {
            return FilledButton(onPressed: () => change(p, 1), child: const Text('أضف'));
          }
          return Row(mainAxisSize: MainAxisSize.min, children: [
            IconButton(onPressed: () => change(p, -1), icon: const Icon(Icons.remove_circle_outline)),
            Text('$q', style: const TextStyle(fontWeight: FontWeight.bold)),
            IconButton(onPressed: () => change(p, 1), icon: const Icon(Icons.add_circle, color: gold)),
          ]);
        },
      );
}

class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String cat = 'الكل', query = '';

  @override
  Widget build(BuildContext context) {
    final list = products.where((p) => (cat == 'الكل' || p.cat == cat) && p.name.contains(query.trim())).toList();
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(slivers: [
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList.list(children: [
              const Text('DARK STORE ⚡', textDirection: TextDirection.ltr, textAlign: TextAlign.right,
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: gold)),
              const Text('مقاضي البيت لحد بابك', style: TextStyle(color: Colors.white60)),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: const LinearGradient(colors: [Color(0xFFE80033), Color(0xFF30109A)]),
                ),
                child: const Row(children: [
                  CircleAvatar(radius: 30, backgroundColor: Colors.white,
                      child: Text('SH', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Color(0xFF30109A)))),
                  SizedBox(width: 14),
                  Expanded(child: Text('منتجات الشعاع\nلتعبئة المواد الغذائية',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white))),
                ]),
              ),
              const SizedBox(height: 14),
              TextField(
                onChanged: (v) => setState(() => query = v),
                decoration: InputDecoration(
                  hintText: 'بتدور على إيه؟',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: card,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                ),
              ),
              const SizedBox(height: 12),
              Wrap(spacing: 8, runSpacing: 4, children: [
                for (final c in cats.entries)
                  ChoiceChip(label: Text('${c.value} ${c.key}'), selected: cat == c.key,
                      onSelected: (_) => setState(() => cat = c.key)),
              ]),
            ]),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 90),
            sliver: SliverGrid.builder(
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 220, mainAxisExtent: 250, crossAxisSpacing: 10, mainAxisSpacing: 10),
              itemCount: list.length,
              itemBuilder: (_, i) {
                final p = list[i];
                return Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: card, borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: p.shouaa ? gold : Colors.transparent)),
                  child: Column(children: [
                    Expanded(child: Center(child: Text(p.emoji, style: const TextStyle(fontSize: 58)))),
                    Text(p.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text(p.size, style: const TextStyle(color: Colors.white54, fontSize: 12)),
                    Text('${p.price} ج.م', style: const TextStyle(color: gold, fontSize: 18, fontWeight: FontWeight.w900)),
                    Qty(p),
                  ]),
                );
              },
            ),
          ),
        ]),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: ValueListenableBuilder(
        valueListenable: cart,
        builder: (_, __, ___) => count == 0
            ? const SizedBox.shrink()
            : FloatingActionButton.extended(
                backgroundColor: gold,
                foregroundColor: bg,
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CartPage())),
                icon: const Icon(Icons.shopping_bag),
                label: Text('السلة ($count) • $total ج.م'),
              ),
      ),
    );
  }
}

class CartPage extends StatefulWidget {
  const CartPage({super.key});
  @override
  State<CartPage> createState() => _CartState();
}

class _CartState extends State<CartPage> {
  final name = TextEditingController(), address = TextEditingController();

  void say(String t) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t)));

  Future<void> send() async {
    if (cart.value.isEmpty) return say('السلة فارغة');
    if (name.text.trim().isEmpty || address.text.trim().isEmpty) return say('اكتب الاسم والعنوان');
    final lines = cart.value.entries.map((e) => '• ${e.key.name} ${e.key.size} × ${e.value} = ${e.key.price * e.value} ج.م');
    final msg = 'طلب من Dark Store\n${lines.join('\n')}\nالإجمالي: $total ج.م\nالاسم: ${name.text}\nالعنوان: ${address.text}';
    final ok = await launchUrl(Uri.parse('https://wa.me/$whatsapp?text=${Uri.encodeComponent(msg)}'),
        mode: LaunchMode.externalApplication);
    if (!ok && mounted) say('تعذر فتح واتساب');
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('سلة المشتريات'), backgroundColor: bg),
        body: ValueListenableBuilder(
          valueListenable: cart,
          builder: (_, m, __) => ListView(padding: const EdgeInsets.all(16), children: [
            for (final e in m.entries)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Text(e.key.emoji, style: const TextStyle(fontSize: 30)),
                title: Text(e.key.name),
                subtitle: Text('${e.key.price * e.value} ج.م'),
                trailing: Qty(e.key),
              ),
            const Divider(),
            Text('الإجمالي: $total ج.م', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: gold)),
            const SizedBox(height: 16),
            TextField(controller: name, decoration: const InputDecoration(labelText: 'الاسم', border: OutlineInputBorder())),
            const SizedBox(height: 10),
            TextField(controller: address, decoration: const InputDecoration(labelText: 'العنوان', border: OutlineInputBorder())),
            const SizedBox(height: 16),
            FilledButton.icon(onPressed: send, icon: const Icon(Icons.send), label: const Text('اطلب عبر واتساب')),
          ]),
        ),
      );
}
