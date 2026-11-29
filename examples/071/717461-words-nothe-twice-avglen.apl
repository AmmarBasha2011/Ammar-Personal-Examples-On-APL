# مثال 717461 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع متوسط الطول (قسمة صحيحة) (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce avglen
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717461-words-nothe-twice-avglen.apl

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
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع 0
  ارجع sum([طول(y) لكل y في r]) // طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("lazy window"), 10, "حالة 2")
تأكد_يساوي(ف("data tent jumps winter window"), 10, "حالة 3")
تأكد_يساوي(ف("garden list eye cloud planet dog night over"), 9, "حالة 4")
تأكد_يساوي(ف("over cloud rocket silver data fox tree bridge tent"), 9, "حالة 5")
