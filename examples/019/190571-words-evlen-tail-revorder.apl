# مثال 190571 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190571-words-evlen-tail-revorder.apl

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
      r.أضف(w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest quick cloud"), ["orest"], "حالة 2")
تأكد_يساوي(ف("list moon banana window"), ["indow", "anana", "oon", "ist"], "حالة 3")
تأكد_يساوي(ف("summer ocean noon loop code"), ["ode", "oop", "oon", "ummer"], "حالة 4")
تأكد_يساوي(ف("list noon dog quick fox kayak summer noon loop"), ["oop", "oon", "ummer", "oon", "ist"], "حالة 5")
