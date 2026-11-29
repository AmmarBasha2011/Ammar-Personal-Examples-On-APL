# مثال 191271 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق تكرار الكلمة، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter exact, map twice, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191271-words-exact-twice-shortest.apl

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
    لو طول(w) == 4:
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("fox yellow"), "", "حالة 2")
تأكد_يساوي(ف("tent bridge stone brown"), "tenttent", "حالة 3")
تأكد_يساوي(ف("fox light eye market noon night kayak"), "noonnoon", "حالة 4")
تأكد_يساوي(ف("dog river light noon winter star noon brown"), "noonnoon", "حالة 5")
