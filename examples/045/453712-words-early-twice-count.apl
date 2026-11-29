# مثال 453712 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق تكرار الكلمة، ونطلع العدد (نسخة بقيم مختلفة)
# words filter early, map twice, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453712-words-early-twice-count.apl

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
      r.أضف(w + w)
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("code"), 1, "حالة 2")
تأكد_يساوي(ف("fox planet level list night"), 3, "حالة 3")
تأكد_يساوي(ف("rocket market code pencil window the planet"), 1, "حالة 4")
تأكد_يساوي(ف("pencil garden item garden summer market data code"), 5, "حالة 5")
