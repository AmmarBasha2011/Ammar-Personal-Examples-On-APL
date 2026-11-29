# مثال 453428 — جملة: ناخد الكلمات طولها زوجي، نطبّق التحويل لكبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter evlen, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453428-words-evlen-upper-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("night"), "", "حالة 2")
تأكد_يساوي(ف("loop window dog ocean the"), "LOOP WINDOW", "حالة 3")
تأكد_يساوي(ف("light level planet noon item radar quick"), "PLANET NOON ITEM", "حالة 4")
تأكد_يساوي(ف("kayak market lazy light market forest tree"), "MARKET LAZY MARKET FOREST TREE", "حالة 5")
