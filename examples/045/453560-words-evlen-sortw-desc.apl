# مثال 453560 — جملة: ناخد الكلمات طولها زوجي، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter evlen, map sortw, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453560-words-evlen-sortw-desc.apl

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
تأكد_يساوي(ف("kayak window"), ["dinoww"], "حالة 2")
تأكد_يساوي(ف("lazy purple apple moon market"), ["mnoo", "elppru", "alyz", "aekmrt"], "حالة 3")
تأكد_يساوي(ف("the item data cloud item tree cloud"), ["eimt", "eimt", "eert", "aadt"], "حالة 4")
تأكد_يساوي(ف("market quick window star star dog purple"), ["elppru", "dinoww", "arst", "arst", "aekmrt"], "حالة 5")
