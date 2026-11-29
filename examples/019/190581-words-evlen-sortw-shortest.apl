# مثال 190581 — جملة: ناخد الكلمات طولها زوجي، نطبّق حروف الكلمة مرتبة، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter evlen, map sortw, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190581-words-evlen-sortw-shortest.apl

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
      r.أضف("".ضم(sorted(w)))
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("orange garden data"), "aadt", "حالة 2")
تأكد_يساوي(ف("yellow fox the kayak rocket star"), "arst", "حالة 3")
تأكد_يساوي(ف("summer dog yellow purple planet silver kayak"), "emmrsu", "حالة 4")
تأكد_يساوي(ف("code garden item planet planet forest"), "cdeo", "حالة 5")
