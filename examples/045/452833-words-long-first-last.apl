# مثال 452833 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق أول حرف، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter long, map first, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452833-words-long-first-last.apl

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
    لو طول(w) > 5:
      r.أضف(w[0])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple"), "", "حالة 2")
تأكد_يساوي(ف("yellow summer summer winter noon list"), "w", "حالة 3")
تأكد_يساوي(ف("rocket pencil market river kayak ocean summer window"), "w", "حالة 4")
تأكد_يساوي(ف("noon bridge quick yellow dog tree fox summer"), "s", "حالة 5")
