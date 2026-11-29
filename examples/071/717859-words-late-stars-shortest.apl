# مثال 717859 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بين نجمتين، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter late, map stars, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717859-words-late-stars-shortest.apl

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
    لو w[0] >= "m":
      r.أضف("*" + w + "*")
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("data market dog"), "*market*", "حالة 2")
تأكد_يساوي(ف("the winter lazy window loop jumps"), "*the*", "حالة 3")
تأكد_يساوي(ف("cloud pencil forest market night garden data stone"), "*night*", "حالة 4")
تأكد_يساوي(ف("eye moon silver loop banana dog"), "*moon*", "حالة 5")
