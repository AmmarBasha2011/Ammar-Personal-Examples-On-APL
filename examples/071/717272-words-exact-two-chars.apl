# مثال 717272 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق أول حرفين، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter exact, map two, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717272-words-exact-two-chars.apl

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
      r.أضف(w[:2])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("summer kayak list"), 2, "حالة 2")
تأكد_يساوي(ف("purple quick list radar rocket"), 4, "حالة 3")
تأكد_يساوي(ف("yellow ocean apple item cloud fox orange the"), 4, "حالة 4")
تأكد_يساوي(ف("stone level garden fox cloud moon kayak river"), 2, "حالة 5")
