# مثال 716479 — جملة: ناخد الكلمات طولها زوجي، نطبّق التحويل لكبير، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter evlen, map upper, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716479-words-evlen-upper-last.apl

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
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("garden moon"), "MOON", "حالة 2")
تأكد_يساوي(ف("market summer orange brown night yellow"), "YELLOW", "حالة 3")
تأكد_يساوي(ف("tree the item garden banana moon planet"), "PLANET", "حالة 4")
تأكد_يساوي(ف("forest item tree brown kayak summer the cloud"), "SUMMER", "حالة 5")
