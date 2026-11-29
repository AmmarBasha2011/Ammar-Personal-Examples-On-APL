# مثال 453022 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق الكلمة بين نجمتين، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter short, map stars, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453022-words-short-stars-cat.apl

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
    لو طول(w) < 6:
      r.أضف("*" + w + "*")
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("purple"), "", "حالة 2")
تأكد_يساوي(ف("brown code star jumps light planet"), "*brown**code**star**jumps**light*", "حالة 3")
تأكد_يساوي(ف("lazy quick cloud dog quick"), "*lazy**quick**cloud**dog**quick*", "حالة 4")
تأكد_يساوي(ف("stone loop stone garden orange kayak radar data"), "*stone**loop**stone**kayak**radar**data*", "حالة 5")
