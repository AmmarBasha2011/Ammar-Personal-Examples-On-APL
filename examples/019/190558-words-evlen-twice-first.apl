# مثال 190558 — جملة: ناخد الكلمات طولها زوجي، نطبّق تكرار الكلمة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter evlen, map twice, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190558-words-evlen-twice-first.apl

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
تأكد_يساوي(ف("fox radar silver"), "silversilver", "حالة 2")
تأكد_يساوي(ف("quick noon pencil code"), "noonnoon", "حالة 3")
تأكد_يساوي(ف("data data item the moon yellow stone"), "datadata", "حالة 4")
تأكد_يساوي(ف("kayak kayak garden summer planet item noon fox window"), "gardengarden", "حالة 5")
