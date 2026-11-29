# مثال 190120 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق آخر حرف، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter vstart, map last, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190120-words-vstart-last-shortest.apl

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
    لو w[0] في "aeiou":
      r.أضف(w[-1])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("code silver"), "", "حالة 2")
تأكد_يساوي(ف("night summer moon over planet"), "r", "حالة 3")
تأكد_يساوي(ف("fox river eye garden moon tent brown"), "e", "حالة 4")
تأكد_يساوي(ف("moon rocket moon radar night bridge list ocean moon"), "n", "حالة 5")
