# مثال 980962 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter late, map first, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980962-words-late-first-join.apl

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
    لو w[0] >= "m":
      r.أضف(w[0])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("yellow radar light"), "y r", "حالة 2")
تأكد_يساوي(ف("kayak eye winter pencil forest planet"), "w p p", "حالة 3")
تأكد_يساوي(ف("jumps planet apple star the"), "p s t", "حالة 4")
تأكد_يساوي(ف("the summer purple banana rocket yellow"), "t s p r y", "حالة 5")
