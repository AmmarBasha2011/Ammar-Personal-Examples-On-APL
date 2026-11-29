# مثال 190019 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter short, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190019-words-short-twice-revorder.apl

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
    لو طول(w) < 5:
      r.أضف(w + w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("night"), [], "حالة 2")
تأكد_يساوي(ف("market the garden window"), ["thethe"], "حالة 3")
تأكد_يساوي(ف("window item loop forest pencil cloud"), ["looploop", "itemitem"], "حالة 4")
تأكد_يساوي(ف("market lazy item apple loop planet"), ["looploop", "itemitem", "lazylazy"], "حالة 5")
