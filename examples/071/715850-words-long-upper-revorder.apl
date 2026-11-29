# مثال 715850 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق التحويل لكبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter long, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715850-words-long-upper-revorder.apl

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
      r.أضف(w.علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("quick"), [], "حالة 2")
تأكد_يساوي(ف("item summer ocean summer dog"), ["SUMMER", "SUMMER"], "حالة 3")
تأكد_يساوي(ف("purple apple bridge data dog lazy"), ["BRIDGE", "PURPLE"], "حالة 4")
تأكد_يساوي(ف("quick over orange banana night loop rocket"), ["ROCKET", "BANANA", "ORANGE"], "حالة 5")
