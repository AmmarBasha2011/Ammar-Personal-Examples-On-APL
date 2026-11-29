# مثال 454374 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع العدد (نسخة بقيم مختلفة)
# words filter nothe, map first, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454374-words-nothe-first-count.apl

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
      r.أضف(w[0])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("jumps level orange"), 3, "حالة 2")
تأكد_يساوي(ف("apple moon quick river radar night"), 6, "حالة 3")
تأكد_يساوي(ف("loop yellow market river tent the"), 5, "حالة 4")
تأكد_يساوي(ف("pencil star market winter stone the code"), 6, "حالة 5")
