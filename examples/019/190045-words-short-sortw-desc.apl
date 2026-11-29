# مثال 190045 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter short, map sortw, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190045-words-short-sortw-desc.apl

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
    لو طول(w) < 5:
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("winter the"), ["eht"], "حالة 2")
تأكد_يساوي(ف("banana level dog orange rocket"), ["dgo"], "حالة 3")
تأكد_يساوي(ف("window winter ocean planet summer"), [], "حالة 4")
تأكد_يساوي(ف("list market list bridge planet rocket night dog"), ["ilst", "ilst", "dgo"], "حالة 5")
