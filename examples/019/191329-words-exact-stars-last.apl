# مثال 191329 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق الكلمة بين نجمتين، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter exact, map stars, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191329-words-exact-stars-last.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("quick stone"), "", "حالة 2")
تأكد_يساوي(ف("purple loop banana purple rocket over"), "*rocket*", "حالة 3")
تأكد_يساوي(ف("market bridge window tent noon"), "*window*", "حالة 4")
تأكد_يساوي(ف("purple yellow summer bridge banana winter yellow"), "*yellow*", "حالة 5")
