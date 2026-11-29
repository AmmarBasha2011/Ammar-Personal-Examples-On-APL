# مثال 716007 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter short, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716007-words-short-rev-desc.apl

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
      r.أضف(w[::-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("rocket"), [], "حالة 2")
تأكد_يساوي(ف("summer light river garden"), ["thgil", "revir"], "حالة 3")
تأكد_يساوي(ف("level night forest tree code"), ["thgin", "level", "eert", "edoc"], "حالة 4")
تأكد_يساوي(ف("brown river the kayak loop level the orange"), ["revir", "pool", "nworb", "level", "kayak", "eht", "eht"], "حالة 5")
