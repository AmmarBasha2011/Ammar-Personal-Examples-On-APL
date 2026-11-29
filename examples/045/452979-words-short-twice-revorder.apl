# مثال 452979 — جملة: ناخد الكلمات الكلمات الأقصر من 4 حروف، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter short, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452979-words-short-twice-revorder.apl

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
    لو طول(w) < 4:
      r.أضف(w + w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("eye orange"), ["eyeeye"], "حالة 2")
تأكد_يساوي(ف("bridge dog river cloud"), ["dogdog"], "حالة 3")
تأكد_يساوي(ف("garden data moon tent apple brown code"), [], "حالة 4")
تأكد_يساوي(ف("garden purple quick tree fox window"), ["foxfox"], "حالة 5")
