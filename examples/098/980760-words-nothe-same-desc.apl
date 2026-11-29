# مثال 980760 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map same, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980760-words-nothe-same-desc.apl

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
تأكد_يساوي(ف("ocean"), ["ocean"], "حالة 2")
تأكد_يساوي(ف("brown quick the garden loop"), ["quick", "loop", "garden", "brown"], "حالة 3")
تأكد_يساوي(ف("item silver market quick rocket rocket"), ["silver", "rocket", "rocket", "quick", "market", "item"], "حالة 4")
تأكد_يساوي(ف("data item rocket ocean winter radar moon garden tree"), ["winter", "tree", "rocket", "radar", "ocean", "moon", "item", "garden", "data"], "حالة 5")
