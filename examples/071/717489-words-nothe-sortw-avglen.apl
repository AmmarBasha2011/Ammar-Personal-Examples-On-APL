# مثال 717489 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع متوسط الطول (قسمة صحيحة) (نسخة بقيم مختلفة)
# words filter nothe, map sortw, reduce avglen
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717489-words-nothe-sortw-avglen.apl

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
      r.أضف("".ضم(sorted(w)))
  لو طول(r) == 0:
    ارجع 0
  ارجع sum([طول(y) لكل y في r]) // طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("cloud list"), 4, "حالة 2")
تأكد_يساوي(ف("garden data brown data winter banana"), 5, "حالة 3")
تأكد_يساوي(ف("light bridge tent noon jumps tent ocean eye"), 4, "حالة 4")
تأكد_يساوي(ف("loop light purple the kayak moon data"), 4, "حالة 5")
