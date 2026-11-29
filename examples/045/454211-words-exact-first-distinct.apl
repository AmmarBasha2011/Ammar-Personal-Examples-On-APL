# مثال 454211 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق أول حرف، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter exact, map first, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454211-words-exact-first-distinct.apl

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
    لو طول(w) == 6:
      r.أضف(w[0])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("list yellow data"), 1, "حالة 2")
تأكد_يساوي(ف("forest radar lazy code"), 1, "حالة 3")
تأكد_يساوي(ف("the radar dog window level cloud bridge"), 2, "حالة 4")
تأكد_يساوي(ف("item stone stone tent quick yellow tent"), 1, "حالة 5")
