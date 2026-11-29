# مثال 190548 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرفين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter evlen, map two, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190548-words-evlen-two-desc.apl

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
      r.أضف(w[:2])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("rocket data"), ["ro", "da"], "حالة 2")
تأكد_يساوي(ف("dog apple light jumps moon apple"), ["mo"], "حالة 3")
تأكد_يساوي(ف("market cloud fox over winter"), ["wi", "ov", "ma"], "حالة 4")
تأكد_يساوي(ف("star moon over planet jumps moon orange stone"), ["st", "pl", "ov", "or", "mo", "mo"], "حالة 5")
