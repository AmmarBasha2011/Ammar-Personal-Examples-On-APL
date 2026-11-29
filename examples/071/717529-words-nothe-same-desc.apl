# مثال 717529 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map same, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717529-words-nothe-same-desc.apl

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
تأكد_يساوي(ف("yellow"), ["yellow"], "حالة 2")
تأكد_يساوي(ف("code item banana item kayak"), ["kayak", "item", "item", "code", "banana"], "حالة 3")
تأكد_يساوي(ف("tent moon market dog radar moon"), ["tent", "radar", "moon", "moon", "market", "dog"], "حالة 4")
تأكد_يساوي(ف("winter level river ocean cloud bridge radar the"), ["winter", "river", "radar", "ocean", "level", "cloud", "bridge"], "حالة 5")
