# مثال 454493 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map same, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454493-words-nothe-same-desc.apl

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
تأكد_يساوي(ف("jumps silver"), ["silver", "jumps"], "حالة 2")
تأكد_يساوي(ف("star tree over fox stone"), ["tree", "stone", "star", "over", "fox"], "حالة 3")
تأكد_يساوي(ف("over planet list loop tree light banana apple"), ["tree", "planet", "over", "loop", "list", "light", "banana", "apple"], "حالة 4")
تأكد_يساوي(ف("loop jumps loop item quick rocket forest fox"), ["rocket", "quick", "loop", "loop", "jumps", "item", "fox", "forest"], "حالة 5")
