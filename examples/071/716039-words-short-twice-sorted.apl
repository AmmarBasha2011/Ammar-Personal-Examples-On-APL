# مثال 716039 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter short, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716039-words-short-twice-sorted.apl

# نقسم الجملة لكلمات
# نفلتر ونحوّل ونجمع

دالة تأكد_يساوي(فعلي, متوقع, اسم):
  لو فعلي != متوقع:
    اطبع "فشل:", اسم
    اطبع "  متوقع:", متوقع
    اطبع "  فعلي:", فعلي
    قياسي_نظام_اخرج(1)
  اطبع "ناجح:", اسم

دالة ف(s):
  r = []
  لكل w في s.تقسيم():
    لو طول(w) < 6:
      r.أضف(w + w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("dog dog code"), ["codecode", "dogdog", "dogdog"], "حالة 2")
تأكد_يساوي(ف("apple dog lazy quick garden dog"), ["appleapple", "dogdog", "dogdog", "lazylazy", "quickquick"], "حالة 3")
تأكد_يساوي(ف("rocket brown moon apple quick code purple"), ["appleapple", "brownbrown", "codecode", "moonmoon", "quickquick"], "حالة 4")
تأكد_يساوي(ف("brown purple river radar forest moon lazy code bridge"), ["brownbrown", "codecode", "lazylazy", "moonmoon", "radarradar", "riverriver"], "حالة 5")
