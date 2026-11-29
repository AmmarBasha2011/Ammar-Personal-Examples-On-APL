# مثال 980756 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980756-words-nothe-same-revorder.apl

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
تأكد_يساوي(ف("rocket"), ["rocket"], "حالة 2")
تأكد_يساوي(ف("market star yellow yellow"), ["yellow", "yellow", "star", "market"], "حالة 3")
تأكد_يساوي(ف("radar tent eye lazy tree yellow river"), ["river", "yellow", "tree", "lazy", "eye", "tent", "radar"], "حالة 4")
تأكد_يساوي(ف("garden planet orange garden banana dog tent orange stone"), ["stone", "orange", "tent", "dog", "banana", "garden", "orange", "planet", "garden"], "حالة 5")
