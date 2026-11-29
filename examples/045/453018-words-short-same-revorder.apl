# مثال 453018 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق الكلمة كما هي، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter short, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453018-words-short-same-revorder.apl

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
    لو طول(w) < 6:
      r.أضف(w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("winter ocean ocean"), ["ocean", "ocean"], "حالة 2")
تأكد_يساوي(ف("level dog tent purple"), ["tent", "dog", "level"], "حالة 3")
تأكد_يساوي(ف("loop list purple pencil summer item planet star"), ["star", "item", "list", "loop"], "حالة 4")
تأكد_يساوي(ف("the winter stone light bridge radar silver over"), ["over", "radar", "light", "stone", "the"], "حالة 5")
