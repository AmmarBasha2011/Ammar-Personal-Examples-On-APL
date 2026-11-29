# مثال 979877 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة كما هي، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979877-words-evlen-same-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("star"), ["star"], "حالة 2")
تأكد_يساوي(ف("orange ocean level brown"), ["orange"], "حالة 3")
تأكد_يساوي(ف("quick light data summer market night silver forest"), ["forest", "silver", "market", "summer", "data"], "حالة 4")
تأكد_يساوي(ف("list noon market pencil summer bridge"), ["bridge", "summer", "pencil", "market", "noon", "list"], "حالة 5")
