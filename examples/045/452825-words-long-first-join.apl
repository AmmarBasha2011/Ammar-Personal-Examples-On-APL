# مثال 452825 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق أول حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter long, map first, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452825-words-long-first-join.apl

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
    لو طول(w) > 4:
      r.أضف(w[0])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("noon garden star"), "g", "حالة 2")
تأكد_يساوي(ف("star the ocean over quick moon"), "o q", "حالة 3")
تأكد_يساوي(ف("winter dog market planet apple forest window lazy"), "w m p a f w", "حالة 4")
تأكد_يساوي(ف("silver river code stone bridge eye cloud kayak the"), "s r s b c k", "حالة 5")
