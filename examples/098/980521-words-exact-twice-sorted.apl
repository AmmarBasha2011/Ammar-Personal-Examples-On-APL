# مثال 980521 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter exact, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980521-words-exact-twice-sorted.apl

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
    لو طول(w) == 6:
      r.أضف(w + w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("fox"), [], "حالة 2")
تأكد_يساوي(ف("banana stone fox forest cloud"), ["bananabanana", "forestforest"], "حالة 3")
تأكد_يساوي(ف("stone tree tree item ocean"), [], "حالة 4")
تأكد_يساوي(ف("fox summer banana loop list ocean tent noon"), ["bananabanana", "summersummer"], "حالة 5")
