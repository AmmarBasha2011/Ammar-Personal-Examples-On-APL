# مثال 979795 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرفين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map two, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979795-words-evlen-two-revorder.apl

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
تأكد_يساوي(ف("loop tree"), ["tr", "lo"], "حالة 2")
تأكد_يساوي(ف("banana data silver level purple star"), ["st", "pu", "si", "da", "ba"], "حالة 3")
تأكد_يساوي(ف("radar rocket radar silver market"), ["ma", "si", "ro"], "حالة 4")
تأكد_يساوي(ف("star star garden star kayak pencil ocean eye"), ["pe", "st", "ga", "st", "st"], "حالة 5")
