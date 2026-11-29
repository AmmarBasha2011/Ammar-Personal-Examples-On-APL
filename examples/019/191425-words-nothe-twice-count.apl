# مثال 191425 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع العدد (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191425-words-nothe-twice-count.apl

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
    لو w != "the":
      r.أضف(w + w)
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("loop rocket jumps"), 3, "حالة 2")
تأكد_يساوي(ف("light the summer river data star"), 5, "حالة 3")
تأكد_يساوي(ف("cloud item dog brown lazy orange"), 6, "حالة 4")
تأكد_يساوي(ف("banana banana market kayak winter yellow stone market rocket"), 9, "حالة 5")
