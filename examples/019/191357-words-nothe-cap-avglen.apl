# مثال 191357 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع متوسط الطول (قسمة صحيحة) (نسخة بقيم مختلفة)
# words filter nothe, map cap, reduce avglen
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191357-words-nothe-cap-avglen.apl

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
      r.أضف(w[0].علوي() + w[1:])
  لو طول(r) == 0:
    ارجع 0
  ارجع sum([طول(y) لكل y في r]) // طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("item level eye"), 4, "حالة 2")
تأكد_يساوي(ف("river ocean garden brown night tree"), 5, "حالة 3")
تأكد_يساوي(ف("summer star forest purple code"), 5, "حالة 4")
تأكد_يساوي(ف("forest garden banana radar cloud garden noon winter orange"), 5, "حالة 5")
