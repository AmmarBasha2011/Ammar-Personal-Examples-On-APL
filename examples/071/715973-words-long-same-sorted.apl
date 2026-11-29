# مثال 715973 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter long, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715973-words-long-same-sorted.apl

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
    لو طول(w) > 3:
      r.أضف(w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("dog tree"), ["tree"], "حالة 2")
تأكد_يساوي(ف("cloud banana garden noon market"), ["banana", "cloud", "garden", "market", "noon"], "حالة 3")
تأكد_يساوي(ف("dog code tent brown market yellow brown"), ["brown", "brown", "code", "market", "tent", "yellow"], "حالة 4")
تأكد_يساوي(ف("market yellow radar silver light jumps tree fox brown"), ["brown", "jumps", "light", "market", "radar", "silver", "tree", "yellow"], "حالة 5")
