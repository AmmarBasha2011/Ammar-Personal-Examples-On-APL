# مثال 453358 — جملة: ناخد الكلمات المتماثلة، نطبّق آخر حرف، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter pal, map last, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453358-words-pal-last-shortest.apl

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
      r.أضف(w[-1])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("kayak bridge ocean"), "k", "حالة 2")
تأكد_يساوي(ف("banana item eye bridge"), "e", "حالة 3")
تأكد_يساوي(ف("cloud rocket window window dog"), "", "حالة 4")
تأكد_يساوي(ف("rocket apple garden planet planet purple apple over purple"), "", "حالة 5")
