# مثال 453595 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة كما هي، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter evlen, map same, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453595-words-evlen-same-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("apple cloud"), 0, "حالة 2")
تأكد_يساوي(ف("noon planet noon code planet"), 3, "حالة 3")
تأكد_يساوي(ف("banana light yellow planet kayak"), 3, "حالة 4")
تأكد_يساوي(ف("radar tree data ocean pencil pencil over over"), 4, "حالة 5")
