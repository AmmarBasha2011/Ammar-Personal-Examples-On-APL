# مثال 979809 — جملة: ناخد الكلمات طولها زوجي، نطبّق تكرار الكلمة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter evlen, map twice, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979809-words-evlen-twice-first.apl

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
تأكد_يساوي(ف("dog summer"), "summersummer", "حالة 2")
تأكد_يساوي(ف("data over orange loop kayak rocket"), "datadata", "حالة 3")
تأكد_يساوي(ف("moon forest yellow loop pencil item"), "moonmoon", "حالة 4")
تأكد_يساوي(ف("level tree item light planet eye lazy purple star"), "treetree", "حالة 5")
