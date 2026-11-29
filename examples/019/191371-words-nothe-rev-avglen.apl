# مثال 191371 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع متوسط الطول (قسمة صحيحة) (نسخة بقيم مختلفة)
# words filter nothe, map rev, reduce avglen
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191371-words-nothe-rev-avglen.apl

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
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع 0
  ارجع sum([طول(y) لكل y في r]) // طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("winter kayak yellow"), 5, "حالة 2")
تأكد_يساوي(ف("garden level garden silver"), 5, "حالة 3")
تأكد_يساوي(ف("ocean moon loop river code winter quick"), 4, "حالة 4")
تأكد_يساوي(ف("garden quick eye market apple lazy banana lazy brown"), 4, "حالة 5")
