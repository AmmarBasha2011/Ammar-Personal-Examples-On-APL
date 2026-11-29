# مثال 716566 — جملة: ناخد الكلمات طولها زوجي، نطبّق تكرار الكلمة، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter evlen, map twice, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716566-words-evlen-twice-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("moon code stone"), 2, "حالة 2")
تأكد_يساوي(ف("banana data garden forest summer"), 5, "حالة 3")
تأكد_يساوي(ف("item fox planet tree forest brown tree quick"), 4, "حالة 4")
تأكد_يساوي(ف("pencil garden tent cloud fox data"), 4, "حالة 5")
