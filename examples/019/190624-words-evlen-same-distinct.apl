# مثال 190624 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة كما هي، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter evlen, map same, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190624-words-evlen-same-distinct.apl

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
تأكد_يساوي(ف("night moon yellow"), 2, "حالة 2")
تأكد_يساوي(ف("data market the radar"), 2, "حالة 3")
تأكد_يساوي(ف("code stone quick garden ocean tree"), 3, "حالة 4")
تأكد_يساوي(ف("garden radar kayak bridge quick moon winter silver radar"), 5, "حالة 5")
