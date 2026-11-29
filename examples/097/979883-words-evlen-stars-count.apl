# مثال 979883 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بين نجمتين، ونطلع العدد (نسخة بقيم مختلفة)
# words filter evlen, map stars, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979883-words-evlen-stars-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("apple purple quick"), 1, "حالة 2")
تأكد_يساوي(ف("winter silver summer market list"), 5, "حالة 3")
تأكد_يساوي(ف("star ocean stone radar bridge silver"), 3, "حالة 4")
تأكد_يساوي(ف("forest loop level night garden purple rocket"), 5, "حالة 5")
