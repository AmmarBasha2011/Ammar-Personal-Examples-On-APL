# مثال 453422 — جملة: ناخد الكلمات المتماثلة، نطبّق الكلمة بين نجمتين، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter pal, map stars, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453422-words-pal-stars-longest.apl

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
    لو w == w[::-1]:
      r.أضف("*" + w + "*")
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("summer level garden"), "*level*", "حالة 2")
تأكد_يساوي(ف("summer forest code list summer over"), "", "حالة 3")
تأكد_يساوي(ف("night noon dog tree apple the silver window"), "*noon*", "حالة 4")
تأكد_يساوي(ف("winter banana star tent orange yellow lazy tree level"), "*level*", "حالة 5")
