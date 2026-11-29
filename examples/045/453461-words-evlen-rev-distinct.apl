# مثال 453461 — جملة: ناخد الكلمات طولها زوجي، نطبّق عكس الكلمة، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter evlen, map rev, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453461-words-evlen-rev-distinct.apl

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
      r.أضف(w[::-1])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("window stone apple"), 1, "حالة 2")
تأكد_يساوي(ف("light tree pencil purple"), 3, "حالة 3")
تأكد_يساوي(ف("night summer winter rocket orange code fox data"), 6, "حالة 4")
تأكد_يساوي(ف("winter level silver dog cloud window"), 3, "حالة 5")
