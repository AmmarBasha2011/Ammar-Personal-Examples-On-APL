# مثال 189871 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter long, map first, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189871-words-long-first-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("apple"), [], "حالة 2")
تأكد_يساوي(ف("stone planet cloud rocket moon yellow"), ["y", "r", "p"], "حالة 3")
تأكد_يساوي(ف("light yellow level jumps tree dog jumps tent"), ["y"], "حالة 4")
تأكد_يساوي(ف("brown dog window quick tree dog tent stone kayak"), ["w"], "حالة 5")
