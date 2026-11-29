# مثال 454345 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع متوسط الطول (قسمة صحيحة) (نسخة بقيم مختلفة)
# words filter nothe, map cap, reduce avglen
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454345-words-nothe-cap-avglen.apl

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
تأكد_يساوي(ف("quick over over"), 4, "حالة 2")
تأكد_يساوي(ف("cloud moon tree jumps tent radar"), 4, "حالة 3")
تأكد_يساوي(ف("eye quick yellow stone quick silver bridge"), 5, "حالة 4")
تأكد_يساوي(ف("radar noon over noon star brown loop rocket code"), 4, "حالة 5")
