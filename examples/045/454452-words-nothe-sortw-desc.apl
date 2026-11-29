# مثال 454452 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map sortw, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454452-words-nothe-sortw-desc.apl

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
    لو w != "the":
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("yellow forest list"), ["ilst", "ellowy", "eforst"], "حالة 2")
تأكد_يساوي(ف("stone fox banana forest cloud"), ["fox", "enost", "eforst", "cdlou", "aaabnn"], "حالة 3")
تأكد_يساوي(ف("ocean purple pencil winter jumps"), ["jmpsu", "elppru", "einrtw", "ceilnp", "aceno"], "حالة 4")
تأكد_يساوي(ف("lazy winter data code tree lazy banana purple ocean"), ["elppru", "einrtw", "eert", "cdeo", "alyz", "alyz", "aceno", "aadt", "aaabnn"], "حالة 5")
