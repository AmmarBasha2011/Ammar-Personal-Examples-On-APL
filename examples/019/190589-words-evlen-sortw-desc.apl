# مثال 190589 — جملة: ناخد الكلمات طولها زوجي، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter evlen, map sortw, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190589-words-evlen-sortw-desc.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("the data"), ["aadt"], "حالة 2")
تأكد_يساوي(ف("night over brown cloud cloud tent"), ["eorv", "entt"], "حالة 3")
تأكد_يساوي(ف("fox purple data lazy jumps winter summer eye"), ["emmrsu", "elppru", "einrtw", "alyz", "aadt"], "حالة 4")
تأكد_يساوي(ف("garden yellow kayak window level over"), ["eorv", "ellowy", "dinoww", "adegnr"], "حالة 5")
