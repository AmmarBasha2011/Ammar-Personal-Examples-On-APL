# مثال 190004 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق آخر حرف، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter short, map last, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190004-words-short-last-cat.apl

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
      r.أضف(w[-1])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("level tent"), "t", "حالة 2")
تأكد_يساوي(ف("level item rocket tent silver"), "mt", "حالة 3")
تأكد_يساوي(ف("market eye bridge light orange summer winter"), "e", "حالة 4")
تأكد_يساوي(ف("window code tent tree tree rocket radar stone purple"), "etee", "حالة 5")
