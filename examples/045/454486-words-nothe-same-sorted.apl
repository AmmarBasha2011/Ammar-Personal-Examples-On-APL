# مثال 454486 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454486-words-nothe-same-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("bridge planet"), ["bridge", "planet"], "حالة 2")
تأكد_يساوي(ف("the summer tree purple ocean orange"), ["ocean", "orange", "purple", "summer", "tree"], "حالة 3")
تأكد_يساوي(ف("the item pencil tent noon"), ["item", "noon", "pencil", "tent"], "حالة 4")
تأكد_يساوي(ف("tent rocket the tree planet night dog cloud"), ["cloud", "dog", "night", "planet", "rocket", "tent", "tree"], "حالة 5")
