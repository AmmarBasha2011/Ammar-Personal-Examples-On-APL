# مثال 191501 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191501-words-nothe-same-revorder.apl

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
تأكد_يساوي(ف("stone night code"), ["code", "night", "stone"], "حالة 2")
تأكد_يساوي(ف("ocean quick radar cloud forest forest"), ["forest", "forest", "cloud", "radar", "quick", "ocean"], "حالة 3")
تأكد_يساوي(ف("dog radar bridge data tent garden star item"), ["item", "star", "garden", "tent", "data", "bridge", "radar", "dog"], "حالة 4")
تأكد_يساوي(ف("level lazy tree list tree loop garden moon"), ["moon", "garden", "loop", "tree", "list", "tree", "lazy", "level"], "حالة 5")
