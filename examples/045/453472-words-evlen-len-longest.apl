# مثال 453472 — جملة: ناخد الكلمات طولها زوجي، نطبّق طول الكلمة كنص، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter evlen, map len, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453472-words-evlen-len-longest.apl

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
      r.أضف(str(طول(w)))
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("light planet garden"), "6", "حالة 2")
تأكد_يساوي(ف("tree kayak purple forest tent"), "4", "حالة 3")
تأكد_يساوي(ف("planet level silver purple summer market garden moon"), "6", "حالة 4")
تأكد_يساوي(ف("radar winter market light light orange tent rocket bridge"), "6", "حالة 5")
