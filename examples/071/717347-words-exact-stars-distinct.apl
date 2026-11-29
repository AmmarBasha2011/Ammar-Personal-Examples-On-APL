# مثال 717347 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق الكلمة بين نجمتين، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter exact, map stars, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717347-words-exact-stars-distinct.apl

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
    لو طول(w) == 5:
      r.أضف("*" + w + "*")
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("eye market the"), 0, "حالة 2")
تأكد_يساوي(ف("fox cloud data winter the the"), 1, "حالة 3")
تأكد_يساوي(ف("item list loop moon eye list lazy silver"), 0, "حالة 4")
تأكد_يساوي(ف("moon dog market dog bridge market apple stone bridge"), 2, "حالة 5")
