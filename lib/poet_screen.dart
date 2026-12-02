import 'package:flutter/material.dart';
import 'app_theme.dart';

/// Poet profile & back-cover literary appreciation ("شاعر" tab).
/// Includes Haris Bilal's portrait, the complete essay from the back
/// cover of the printed book, Shahin Abbas's closing couplet,
/// publication details, and dedication/acknowledgments.
class PoetScreen extends StatelessWidget {
  const PoetScreen({super.key});

  static const _backCoverParagraphs = [
    'حارث بلال کا شمار اردو غزل کے اُن خوش نصیب نوجوان شعرا میں ہوتا ہے جو اپنی کتاب کی اشاعت سے پہلے ہی توجہ کا مرکز بن جاتے ہیں۔ ”ہم شجر“ حارث بلال کا پہلا شعری مجموعہ ہے جس میں شاعر نے زندگی اور کائنات کو محض صاحبِ فن ہونے کے تعلق سے نہیں صاحبِ اسرار ہونے کی حیثیت سے بھی دیکھا ہے۔ یوں حارث کی غزل میں تہہ داری کی ایسی صورت نظر آتی ہے جہاں ہر پرت دوسرے پرت کے اسرار کو کبھی ہوا دینے لگتا ہے اور کبھی اُس کا محافظ بن جاتا ہے۔ دونوں صورتوں میں سینۂ کائنات پر تنی راز و نیاز کی یہ چادر یوں دکھائی دیتی ہے جیسے اوپر تلے سات آسمان ہوں جن کا مسئلہ یہ نہیں کہ کس آسمان کو کس کا سہارا ہے، بلکہ کچھ اور ہے۔',
    'شاعر کو اس بات سے غرض نہیں کہ زمین تک آتی ہوئی یہ روشنی جس ستارے کی ہے وہ کس وقت کس آسمان پر پایا جاتا ہے مگر یہ تجسس ضرور رہتا ہے کہ یہ روشنی اپنے آخری پڑاؤ میں کن بستیوں تک پہنچتی ہے، جھونپڑیوں کے کن چراغوں میں ضم ہوتی ہے اور اندر مسہریوں میں خواب دیکھنے والوں کے ساتھ کیسے پیش آتی ہے۔ بیانیہ کی یہ وہ صورت ہے جس میں مجرد اور معلوم لینڈ سکیپ سیال اور غیر مرئی حجم میں تبدیل ہو کر ہر دستیاب جگہ پر موجود نظر آتا ہے۔',
    'حارث کی تازہ کاری کا دائرہ غزل کی زمینوں اور مصرع کی ٹریٹمنٹ سے لے کر اُن کے موضوعات تک پھیلا ہوا ہے۔ یوں لگتا ہے وہ کچھ مختلف لکھنے کی خواہش میں واردات کی باطنی نوعیت کے بارے زیادہ سنجیدہ ہیں اور ہمکلامی یا خودکلامی کے عمل میں اپنے روئے سخن کی استقامت کے قائل ہیں۔ داخلی مشاہدے کی یہ وہ منزل ہے جو خارجی دُنیا میں بھی اُن کے ارتکاز اور مرکز شناسی کے عمل کو متاثر نہیں کرتی، بلکہ تسلسل عطا کرتی ہے اور ساری محبتوں کو ایک ہی محبت قرار دیتی ہے۔ اسرار در اسرار صورت گری کا یہ منفرد عمل شخصی انفراد کے بغیر ناممکن ہے اور شخصی انفراد میراث یا اجارہ سے نہیں گریز، ایثار اور بے نیازی کو استحقاق تصور کرنے والوں کو حاصل ہوتا ہے۔ (گواہی کے لیے کتاب کے منتخب اشعار اندر فلیپ میں دیے گئے ہیں)',
  ];

  static const _bookFacts = [
    ('نامِ کتاب', 'ہم شجر'),
    ('شاعر', 'حارث بلال (سرگودھا)'),
    ('طبع اول', '2025ء'),
    ('ناشر', 'کولاج پبلی کیشنز، لاہور'),
    ('معاونت', 'مجلسِ ترقیِ ادب'),
    ('سرورق', 'ارشد حسین'),
    ('مطبع', 'حاجی منیر کمبوہ اینڈ سنز، لاہور'),
    ('صفحات', '139'),
    ('قیمت', '1000 روپے / 20 ڈالر'),
    ('ISBN', '978-969-7987-44-3'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            const SliverAppBar(
              backgroundColor: AppColors.cream,
              surfaceTintColor: Colors.transparent,
              scrolledUnderElevation: 0,
              elevation: 0,
              pinned: true,
              centerTitle: true,
              title: Text(
                'تعارفِ شاعر',
                style: TextStyle(
                  fontFamily: kNastaleeqFont,
                  color: AppColors.primary,
                  fontSize: 24,
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  const _PoetHeaderCard(),
                  const SizedBox(height: 16),
                  _SectionCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (int i = 0; i < _backCoverParagraphs.length; i++) ...[
                          Text(
                            _backCoverParagraphs[i],
                            textAlign: TextAlign.justify,
                            style: const TextStyle(
                              fontFamily: kNastaleeqFont,
                              fontSize: 18,
                              height: 2.05,
                              color: AppColors.ink,
                            ),
                          ),
                          if (i != _backCoverParagraphs.length - 1)
                            const SizedBox(height: 16),
                        ],
                        const SizedBox(height: 22),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 18,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.05),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: AppColors.primary.withValues(alpha: 0.16),
                            ),
                          ),
                          child: const Column(
                            children: [
                              Text(
                                'بکھرتی پتیاں جھک کر سمیٹنے والے',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: kNastaleeqFont,
                                  fontSize: 22,
                                  height: 1.9,
                                  color: AppColors.primary,
                                ),
                              ),
                              Text(
                                'یہ بوجھ اٹھتا نہیں ہے جو تو اٹھاتا ہے',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: kNastaleeqFont,
                                  fontSize: 22,
                                  height: 1.9,
                                  color: AppColors.primary,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                '(شاہین عباس)',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: kNastaleeqFont,
                                  fontSize: 16,
                                  color: AppColors.inkSoft,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  _SectionCard(
                    title: 'انتساب و تشکر',
                    icon: Icons.favorite_border_rounded,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 14,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.cream,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: const Column(
                            children: [
                              Text(
                                'بے بدل ہے مرے ماں باپ کا ہونا مجھ پر',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: kNastaleeqFont,
                                  fontSize: 20,
                                  height: 1.8,
                                  color: AppColors.ink,
                                ),
                              ),
                              Text(
                                'جس طرح پیڑ سے دیوار کا سایہ مل جائے',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: kNastaleeqFont,
                                  fontSize: 20,
                                  height: 1.8,
                                  color: AppColors.ink,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 14),
                        const Text(
                          'تشکر: جناب عباس تابش، جناب شاہین عباس، جناب سرفراز آرش، ڈاکٹر عدنان بشیر، جناب حماد نیازی، ڈاکٹر ازور شیرازی، جناب ملک رمضان انور۔',
                          style: TextStyle(
                            fontFamily: kNastaleeqFont,
                            fontSize: 17,
                            height: 1.9,
                            color: AppColors.inkSoft,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  _SectionCard(
                    title: 'تفصیلاتِ کتاب',
                    icon: Icons.info_outline_rounded,
                    child: Column(
                      children: [
                        for (int i = 0; i < _bookFacts.length; i++) ...[
                          _FactRow(
                            label: _bookFacts[i].$1,
                            value: _bookFacts[i].$2,
                          ),
                          if (i != _bookFacts.length - 1)
                            const Divider(height: 18, thickness: 0.7),
                        ],
                      ],
                    ),
                  ),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PoetHeaderCard extends StatelessWidget {
  const _PoetHeaderCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.border),
              boxShadow: [
                BoxShadow(
                  color: AppColors.ink.withValues(alpha: 0.1),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(13),
              child: Image.asset(
                'assets/images/poet.jpg',
                width: 96,
                height: 120,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'حارث بلال',
                  style: TextStyle(
                    fontFamily: kNastaleeqFont,
                    fontSize: 34,
                    color: AppColors.primary,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'نوجوان اردو غزل گو شاعر • سرگودھا',
                  style: TextStyle(
                    fontFamily: kNastaleeqFont,
                    fontSize: 16,
                    color: AppColors.inkSoft,
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: AppColors.primary.withValues(alpha: 0.18),
                    ),
                  ),
                  child: const Text(
                    'ہم شجر — طبع اول 2025ء',
                    style: TextStyle(
                      fontFamily: kNastaleeqFont,
                      fontSize: 14,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String? title;
  final IconData? icon;
  final Widget child;

  const _SectionCard({
    this.title,
    this.icon,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (title != null) ...[
            Row(
              children: [
                if (icon != null) ...[
                  Icon(icon, color: AppColors.primary, size: 20),
                  const SizedBox(width: 8),
                ],
                Expanded(
                  child: Text(
                    title!,
                    style: const TextStyle(
                      fontFamily: kNastaleeqFont,
                      fontSize: 22,
                      height: 1.5,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
          ],
          child,
        ],
      ),
    );
  }
}

class _FactRow extends StatelessWidget {
  final String label;
  final String value;

  const _FactRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 90,
          child: Text(
            label,
            style: const TextStyle(
              fontFamily: kNastaleeqFont,
              fontSize: 16,
              color: AppColors.inkSoft,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontFamily: kNastaleeqFont,
              fontSize: 16,
              color: AppColors.ink,
            ),
          ),
        ),
      ],
    );
  }
}
