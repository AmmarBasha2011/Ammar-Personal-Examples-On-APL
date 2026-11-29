# مثال 191242 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق أول حرف، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter exact, map first, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191242-words-exact-first-first.apl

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
    لو طول(w) == 4:
      r.أضف(w[0])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("list planet level"), "l", "حالة 2")
تأكد_يساوي(ف("loop planet tent apple"), "l", "حالة 3")
تأكد_يساوي(ف("garden yellow bridge data lazy list light"), "d", "حالة 4")
تأكد_يساوي(ف("data moon the list jumps river ocean tent window"), "d", "حالة 5")
