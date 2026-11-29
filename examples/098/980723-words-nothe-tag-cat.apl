# مثال 980723 — جملة: ناخد الكلمات غير the، نطبّق أول حرف مع الطول، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter nothe, map tag, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980723-words-nothe-tag-cat.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("banana garden"), "b6g6", "حالة 2")
تأكد_يساوي(ف("level river night moon rocket"), "l5r5n5m4r6", "حالة 3")
تأكد_يساوي(ف("loop pencil forest cloud planet silver river winter"), "l4p6f6c5p6s6r5w6", "حالة 4")
تأكد_يساوي(ف("radar star silver rocket purple summer light light data"), "r5s4s6r6p6s6l5l5d4", "حالة 5")
