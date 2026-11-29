# مثال 190825 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بين نجمتين، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter early, map stars, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190825-words-early-stars-shortest.apl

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
    لو w[0] < "m":
      r.أضف("*" + w + "*")
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("banana noon brown"), "*brown*", "حالة 2")
تأكد_يساوي(ف("tree lazy pencil cloud"), "*lazy*", "حالة 3")
تأكد_يساوي(ف("level silver noon orange moon star"), "*level*", "حالة 4")
تأكد_يساوي(ف("banana cloud orange pencil light purple yellow level planet"), "*cloud*", "حالة 5")
