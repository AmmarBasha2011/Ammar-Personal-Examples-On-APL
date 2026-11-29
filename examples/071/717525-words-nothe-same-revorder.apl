# مثال 717525 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717525-words-nothe-same-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("garden"), ["garden"], "حالة 2")
تأكد_يساوي(ف("summer summer planet purple moon market"), ["market", "moon", "purple", "planet", "summer", "summer"], "حالة 3")
تأكد_يساوي(ف("tent apple stone tent dog"), ["dog", "tent", "stone", "apple", "tent"], "حالة 4")
تأكد_يساوي(ف("night lazy ocean cloud tree market"), ["market", "tree", "cloud", "ocean", "lazy", "night"], "حالة 5")
