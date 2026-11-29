# مثال 716300 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق تكرار الكلمة، ونطلع متوسط الطول (قسمة صحيحة) (نسخة بقيم مختلفة)
# words filter vend, map twice, reduce avglen
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716300-words-vend-twice-avglen.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع 0
  ارجع sum([طول(y) لكل y في r]) // طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("eye window"), 6, "حالة 2")
تأكد_يساوي(ف("river item orange dog planet bridge"), 12, "حالة 3")
تأكد_يساوي(ف("apple stone market apple radar lazy level"), 10, "حالة 4")
تأكد_يساوي(ف("bridge yellow level banana cloud dog garden jumps tree"), 10, "حالة 5")
