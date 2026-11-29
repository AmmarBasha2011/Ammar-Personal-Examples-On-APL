# مثال 980761 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع متوسط الطول (قسمة صحيحة) (نسخة بقيم مختلفة)
# words filter nothe, map same, reduce avglen
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980761-words-nothe-same-avglen.apl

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
  لو طول(r) == 0:
    ارجع 0
  ارجع sum([طول(y) لكل y في r]) // طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("quick"), 5, "حالة 2")
تأكد_يساوي(ف("yellow forest star data apple tree"), 4, "حالة 3")
تأكد_يساوي(ف("purple yellow rocket quick kayak item rocket over"), 5, "حالة 4")
تأكد_يساوي(ف("star winter quick river purple level winter forest"), 5, "حالة 5")
