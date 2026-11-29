# مثال 715844 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق التحويل لكبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter long, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715844-words-long-upper-join.apl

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
    لو طول(w) > 4:
      r.أضف(w.علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("light quick winter"), "LIGHT QUICK WINTER", "حالة 2")
تأكد_يساوي(ف("apple ocean item list the eye"), "APPLE OCEAN", "حالة 3")
تأكد_يساوي(ف("star kayak moon loop tree silver"), "KAYAK SILVER", "حالة 4")
تأكد_يساوي(ف("over data moon the code moon summer cloud"), "SUMMER CLOUD", "حالة 5")
