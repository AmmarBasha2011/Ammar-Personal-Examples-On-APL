# مثال 190544 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرفين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map two, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190544-words-evlen-two-revorder.apl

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
      r.أضف(w[:2])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("the banana market"), ["ma", "ba"], "حالة 2")
تأكد_يساوي(ف("banana silver code apple apple"), ["co", "si", "ba"], "حالة 3")
تأكد_يساوي(ف("data code light purple orange fox list"), ["li", "or", "pu", "co", "da"], "حالة 4")
تأكد_يساوي(ف("jumps item eye winter banana moon kayak radar fox"), ["mo", "ba", "wi", "it"], "حالة 5")
