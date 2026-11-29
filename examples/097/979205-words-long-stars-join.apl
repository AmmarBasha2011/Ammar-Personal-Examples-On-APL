# مثال 979205 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter long, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979205-words-long-stars-join.apl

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
      r.أضف("*" + w + "*")
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("night star silver"), "*silver*", "حالة 2")
تأكد_يساوي(ف("lazy planet planet summer level over"), "*planet* *planet* *summer*", "حالة 3")
تأكد_يساوي(ف("list data rocket data apple"), "*rocket*", "حالة 4")
تأكد_يساوي(ف("light code jumps brown lazy data over silver moon"), "*silver*", "حالة 5")
