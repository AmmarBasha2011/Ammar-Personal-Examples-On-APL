# مثال 454480 — جملة: ناخد الكلمات غير the، نطبّق العكس بحروف كبيرة، ونطلع متوسط الطول (قسمة صحيحة) (نسخة بقيم مختلفة)
# words filter nothe, map revup, reduce avglen
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454480-words-nothe-revup-avglen.apl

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
      r.أضف(w[::-1].علوي())
  لو طول(r) == 0:
    ارجع 0
  ارجع sum([طول(y) لكل y في r]) // طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("lazy tree list"), 4, "حالة 2")
تأكد_يساوي(ف("silver kayak apple tent purple ocean"), 5, "حالة 3")
تأكد_يساوي(ف("planet orange garden the brown orange loop over"), 5, "حالة 4")
تأكد_يساوي(ف("bridge summer river pencil bridge brown fox"), 5, "حالة 5")
