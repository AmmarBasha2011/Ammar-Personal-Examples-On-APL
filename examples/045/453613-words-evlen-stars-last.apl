# مثال 453613 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بين نجمتين، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter evlen, map stars, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453613-words-evlen-stars-last.apl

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
    لو طول(w) % 2 == 0:
      r.أضف("*" + w + "*")
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("over planet pencil"), "*pencil*", "حالة 2")
تأكد_يساوي(ف("window eye rocket star"), "*star*", "حالة 3")
تأكد_يساوي(ف("item kayak forest cloud orange"), "*orange*", "حالة 4")
تأكد_يساوي(ف("night over night banana banana dog quick moon window"), "*window*", "حالة 5")
