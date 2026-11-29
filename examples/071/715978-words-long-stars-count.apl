# مثال 715978 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق الكلمة بين نجمتين، ونطلع العدد (نسخة بقيم مختلفة)
# words filter long, map stars, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715978-words-long-stars-count.apl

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
      r.أضف("*" + w + "*")
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("rocket summer pencil"), 3, "حالة 2")
تأكد_يساوي(ف("fox star silver yellow code item"), 2, "حالة 3")
تأكد_يساوي(ف("kayak level banana yellow brown tent winter"), 3, "حالة 4")
تأكد_يساوي(ف("stone quick radar purple market silver"), 3, "حالة 5")
