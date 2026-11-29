# مثال 191400 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter nothe, map last, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191400-words-nothe-last-cat.apl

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
    لو w != "the":
      r.أضف(w[-1])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("stone"), "e", "حالة 2")
تأكد_يساوي(ف("stone night light bridge list"), "ettet", "حالة 3")
تأكد_يساوي(ف("light market river window forest dog"), "ttrwtg", "حالة 4")
تأكد_يساوي(ف("orange level tree tree fox tree kayak tree"), "eleexeke", "حالة 5")
