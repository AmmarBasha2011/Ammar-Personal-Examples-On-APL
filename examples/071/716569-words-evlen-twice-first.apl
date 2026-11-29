# مثال 716569 — جملة: ناخد الكلمات طولها زوجي، نطبّق تكرار الكلمة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter evlen, map twice, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716569-words-evlen-twice-first.apl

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
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("night quick dog"), "", "حالة 2")
تأكد_يساوي(ف("tent orange window river level brown"), "tenttent", "حالة 3")
تأكد_يساوي(ف("over summer quick loop night star tree"), "overover", "حالة 4")
تأكد_يساوي(ف("summer level night stone ocean yellow"), "summersummer", "حالة 5")
