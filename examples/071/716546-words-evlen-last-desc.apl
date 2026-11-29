# مثال 716546 — جملة: ناخد الكلمات طولها زوجي، نطبّق آخر حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter evlen, map last, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716546-words-evlen-last-desc.apl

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
      r.أضف(w[-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("rocket"), ["t"], "حالة 2")
تأكد_يساوي(ف("garden list quick light yellow"), ["w", "t", "n"], "حالة 3")
تأكد_يساوي(ف("moon banana jumps dog market apple fox data"), ["t", "n", "a", "a"], "حالة 4")
تأكد_يساوي(ف("the yellow item yellow star banana light moon"), ["w", "w", "r", "n", "m", "a"], "حالة 5")
