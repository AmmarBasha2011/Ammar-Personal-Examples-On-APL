# مثال 191239 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق أول حرف، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter exact, map first, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191239-words-exact-first-distinct.apl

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
    لو طول(w) == 5:
      r.أضف(w[0])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("data bridge"), 0, "حالة 2")
تأكد_يساوي(ف("winter eye quick night bridge"), 2, "حالة 3")
تأكد_يساوي(ف("river pencil lazy code river"), 1, "حالة 4")
تأكد_يساوي(ف("purple purple yellow eye light summer banana code list"), 1, "حالة 5")
