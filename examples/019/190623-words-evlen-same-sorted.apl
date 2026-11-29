# مثال 190623 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter evlen, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190623-words-evlen-same-sorted.apl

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
      r.أضف(w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tree yellow"), ["tree", "yellow"], "حالة 2")
تأكد_يساوي(ف("rocket star brown bridge window"), ["bridge", "rocket", "star", "window"], "حالة 3")
تأكد_يساوي(ف("moon summer planet radar purple"), ["moon", "planet", "purple", "summer"], "حالة 4")
تأكد_يساوي(ف("tree stone moon river moon river silver"), ["moon", "moon", "silver", "tree"], "حالة 5")
