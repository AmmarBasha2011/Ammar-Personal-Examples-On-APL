# مثال 453605 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بين نجمتين، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter evlen, map stars, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453605-words-evlen-stars-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("moon"), "*moon*", "حالة 2")
تأكد_يساوي(ف("dog yellow stone eye rocket banana"), "*yellow**rocket**banana*", "حالة 3")
تأكد_يساوي(ف("river dog dog fox pencil"), "*pencil*", "حالة 4")
تأكد_يساوي(ف("tent forest winter planet silver item quick data ocean"), "*tent**forest**winter**planet**silver**item**data*", "حالة 5")
