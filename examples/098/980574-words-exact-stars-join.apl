# مثال 980574 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter exact, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980574-words-exact-stars-join.apl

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
      r.أضف("*" + w + "*")
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("forest moon"), "*forest*", "حالة 2")
تأكد_يساوي(ف("list planet tent planet"), "*planet* *planet*", "حالة 3")
تأكد_يساوي(ف("lazy banana river river yellow light purple eye"), "*banana* *yellow* *purple*", "حالة 4")
تأكد_يساوي(ف("tent winter ocean winter market loop"), "*winter* *winter* *market*", "حالة 5")
