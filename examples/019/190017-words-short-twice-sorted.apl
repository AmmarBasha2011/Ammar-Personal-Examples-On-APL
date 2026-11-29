# مثال 190017 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter short, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190017-words-short-twice-sorted.apl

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
تأكد_يساوي(ف("banana item forest"), ["itemitem"], "حالة 2")
تأكد_يساوي(ف("lazy moon noon level banana"), ["lazylazy", "levellevel", "moonmoon", "noonnoon"], "حالة 3")
تأكد_يساوي(ف("market banana garden banana code light summer"), ["codecode", "lightlight"], "حالة 4")
تأكد_يساوي(ف("silver stone moon quick bridge window purple"), ["moonmoon", "quickquick", "stonestone"], "حالة 5")
