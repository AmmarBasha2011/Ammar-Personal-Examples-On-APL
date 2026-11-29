# مثال 979874 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter evlen, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979874-words-evlen-same-sorted.apl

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
تأكد_يساوي(ف("light tree moon"), ["moon", "tree"], "حالة 2")
تأكد_يساوي(ف("jumps ocean tree star"), ["star", "tree"], "حالة 3")
تأكد_يساوي(ف("planet market level orange night purple planet"), ["market", "orange", "planet", "planet", "purple"], "حالة 4")
تأكد_يساوي(ف("window list orange star banana quick lazy radar"), ["banana", "lazy", "list", "orange", "star", "window"], "حالة 5")
