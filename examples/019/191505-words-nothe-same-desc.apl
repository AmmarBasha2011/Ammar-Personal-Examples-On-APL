# مثال 191505 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map same, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191505-words-nothe-same-desc.apl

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
    لو w != "the":
      r.أضف(w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("pencil yellow market"), ["yellow", "pencil", "market"], "حالة 2")
تأكد_يساوي(ف("rocket code garden brown cloud"), ["rocket", "garden", "code", "cloud", "brown"], "حالة 3")
تأكد_يساوي(ف("radar the light level tent"), ["tent", "radar", "light", "level"], "حالة 4")
تأكد_يساوي(ف("orange brown yellow tree eye tent kayak eye rocket"), ["yellow", "tree", "tent", "rocket", "orange", "kayak", "eye", "eye", "brown"], "حالة 5")
