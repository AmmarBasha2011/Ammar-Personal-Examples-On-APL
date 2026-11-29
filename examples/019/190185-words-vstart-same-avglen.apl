# مثال 190185 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق الكلمة كما هي، ونطلع متوسط الطول (قسمة صحيحة) (نسخة بقيم مختلفة)
# words filter vstart, map same, reduce avglen
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190185-words-vstart-same-avglen.apl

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
    لو w[0] في "aeiou":
      r.أضف(w)
  لو طول(r) == 0:
    ارجع 0
  ارجع sum([طول(y) لكل y في r]) // طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("planet list"), 0, "حالة 2")
تأكد_يساوي(ف("orange tent item winter"), 5, "حالة 3")
تأكد_يساوي(ف("light data brown summer level radar code light"), 0, "حالة 4")
تأكد_يساوي(ف("rocket loop noon quick window pencil night fox over"), 4, "حالة 5")
