# مثال 716128 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق أول حرف، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter vstart, map first, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716128-words-vstart-first-shortest.apl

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
      r.أضف(w[0])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("summer brown list"), "", "حالة 2")
تأكد_يساوي(ف("stone loop list star star river"), "", "حالة 3")
تأكد_يساوي(ف("brown banana the planet apple silver"), "a", "حالة 4")
تأكد_يساوي(ف("brown tent bridge fox window orange summer"), "o", "حالة 5")
