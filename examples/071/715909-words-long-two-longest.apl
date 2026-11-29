# مثال 715909 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق أول حرفين، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter long, map two, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715909-words-long-two-longest.apl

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
      r.أضف(w[:2])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("planet loop"), "pl", "حالة 2")
تأكد_يساوي(ف("planet tree lazy apple kayak"), "pl", "حالة 3")
تأكد_يساوي(ف("forest planet stone summer dog radar rocket banana"), "fo", "حالة 4")
تأكد_يساوي(ف("brown data list tree brown code data level"), "br", "حالة 5")
