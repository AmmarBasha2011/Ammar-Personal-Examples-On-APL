# مثال 716629 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة كما هي، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter evlen, map same, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716629-words-evlen-same-join.apl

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
      r.أضف(w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("purple brown planet"), "purple planet", "حالة 2")
تأكد_يساوي(ف("item ocean list kayak the yellow"), "item list yellow", "حالة 3")
تأكد_يساوي(ف("rocket banana garden list rocket summer loop forest"), "rocket banana garden list rocket summer loop forest", "حالة 4")
تأكد_يساوي(ف("pencil loop forest summer garden code orange item quick"), "pencil loop forest summer garden code orange item", "حالة 5")
