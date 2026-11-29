# مثال 979115 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق أول حرف، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter long, map first, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979115-words-long-first-cat.apl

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
    لو طول(w) > 3:
      r.أضف(w[0])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("market code the"), "mc", "حالة 2")
تأكد_يساوي(ف("apple fox light dog light level"), "alll", "حالة 3")
تأكد_يساوي(ف("stone planet pencil planet silver"), "sppps", "حالة 4")
تأكد_يساوي(ف("garden fox pencil garden code apple cloud"), "gpgcac", "حالة 5")
