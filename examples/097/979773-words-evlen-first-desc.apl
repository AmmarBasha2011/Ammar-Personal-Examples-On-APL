# مثال 979773 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter evlen, map first, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979773-words-evlen-first-desc.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[0])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("the kayak"), [], "حالة 2")
تأكد_يساوي(ف("market moon rocket window tree dog"), ["w", "t", "r", "m", "m"], "حالة 3")
تأكد_يساوي(ف("market over code orange planet purple"), ["p", "p", "o", "o", "m", "c"], "حالة 4")
تأكد_يساوي(ف("item orange loop loop silver lazy forest star"), ["s", "s", "o", "l", "l", "l", "i", "f"], "حالة 5")
