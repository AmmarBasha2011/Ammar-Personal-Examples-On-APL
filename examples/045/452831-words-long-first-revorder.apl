# مثال 452831 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter long, map first, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452831-words-long-first-revorder.apl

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
    لو طول(w) > 5:
      r.أضف(w[0])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest"), ["f"], "حالة 2")
تأكد_يساوي(ف("lazy pencil window tree level"), ["w", "p"], "حالة 3")
تأكد_يساوي(ف("list ocean kayak summer garden summer"), ["s", "g", "s"], "حالة 4")
تأكد_يساوي(ف("over light data winter brown banana market brown apple"), ["m", "b", "w"], "حالة 5")
