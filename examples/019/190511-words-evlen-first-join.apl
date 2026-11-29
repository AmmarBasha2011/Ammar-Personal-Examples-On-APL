# مثال 190511 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter evlen, map first, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190511-words-evlen-first-join.apl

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
      r.أضف(w[0])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple rocket"), "r", "حالة 2")
تأكد_يساوي(ف("tent cloud item purple level light"), "t i p", "حالة 3")
تأكد_يساوي(ف("list fox the market apple data window"), "l m d w", "حالة 4")
تأكد_يساوي(ف("fox forest orange stone ocean ocean"), "f o", "حالة 5")
