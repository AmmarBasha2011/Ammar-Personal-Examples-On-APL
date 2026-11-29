# مثال 454489 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454489-words-nothe-same-revorder.apl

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
تأكد_يساوي(ف("tent"), ["tent"], "حالة 2")
تأكد_يساوي(ف("river ocean loop data"), ["data", "loop", "ocean", "river"], "حالة 3")
تأكد_يساوي(ف("ocean moon planet silver radar orange"), ["orange", "radar", "silver", "planet", "moon", "ocean"], "حالة 4")
تأكد_يساوي(ف("cloud light dog eye tree yellow noon moon forest"), ["forest", "moon", "noon", "yellow", "tree", "eye", "dog", "light", "cloud"], "حالة 5")
