# مثال 716369 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter vend, map stars, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716369-words-vend-stars-shortest.apl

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
    لو w[-1] في "aeiou":
      r.أضف("*" + w + "*")
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple item dog"), "*apple*", "حالة 2")
تأكد_يساوي(ف("stone summer apple orange"), "*stone*", "حالة 3")
تأكد_يساوي(ف("light fox cloud kayak orange bridge ocean ocean"), "*orange*", "حالة 4")
تأكد_يساوي(ف("jumps dog level brown star dog winter purple apple"), "*apple*", "حالة 5")
