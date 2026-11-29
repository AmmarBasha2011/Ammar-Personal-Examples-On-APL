# مثال 190462 — جملة: ناخد الكلمات طولها زوجي، نطبّق التحويل لكبير، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter evlen, map upper, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190462-words-evlen-upper-shortest.apl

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
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("data"), "DATA", "حالة 2")
تأكد_يساوي(ف("ocean purple light tent garden summer"), "TENT", "حالة 3")
تأكد_يساوي(ف("river code cloud silver list apple loop"), "CODE", "حالة 4")
تأكد_يساوي(ف("data code loop garden apple the banana tree"), "DATA", "حالة 5")
