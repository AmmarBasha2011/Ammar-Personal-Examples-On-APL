# مثال 716535 — جملة: ناخد الكلمات طولها زوجي، نطبّق آخر حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter evlen, map last, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716535-words-evlen-last-join.apl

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
      r.أضف(w[-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tree"), "e", "حالة 2")
تأكد_يساوي(ف("light pencil star rocket summer star"), "l r t r r", "حالة 3")
تأكد_يساوي(ف("garden bridge brown window tent rocket"), "n e w t t", "حالة 4")
تأكد_يساوي(ف("orange data code silver code forest rocket list"), "e a e r e t t t", "حالة 5")
