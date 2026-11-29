# مثال 453489 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map first, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453489-words-evlen-first-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("lazy dog rocket"), ["r", "l"], "حالة 2")
تأكد_يساوي(ف("code jumps moon ocean light rocket"), ["r", "m", "c"], "حالة 3")
تأكد_يساوي(ف("apple quick kayak dog the window kayak"), ["w"], "حالة 4")
تأكد_يساوي(ف("market over light orange list tree kayak forest"), ["f", "t", "l", "o", "o", "m"], "حالة 5")
