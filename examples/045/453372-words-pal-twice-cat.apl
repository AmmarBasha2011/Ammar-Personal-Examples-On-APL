# مثال 453372 — جملة: ناخد الكلمات المتماثلة، نطبّق تكرار الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter pal, map twice, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453372-words-pal-twice-cat.apl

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
    لو w == w[::-1]:
      r.أضف(w + w)
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("fox level"), "levellevel", "حالة 2")
تأكد_يساوي(ف("jumps yellow night star jumps silver"), "", "حالة 3")
تأكد_يساوي(ف("purple list forest brown summer"), "", "حالة 4")
تأكد_يساوي(ف("rocket market rocket planet noon noon code"), "noonnoonnoonnoon", "حالة 5")
