# مثال 454439 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع متوسط الطول (قسمة صحيحة) (نسخة بقيم مختلفة)
# words filter nothe, map tail, reduce avglen
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454439-words-nothe-tail-avglen.apl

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
      r.أضف(w[1:])
  لو طول(r) == 0:
    ارجع 0
  ارجع sum([طول(y) لكل y في r]) // طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("tent"), 3, "حالة 2")
تأكد_يساوي(ف("pencil winter river river"), 4, "حالة 3")
تأكد_يساوي(ف("rocket dog rocket over moon planet planet item"), 3, "حالة 4")
تأكد_يساوي(ف("item light banana banana purple code quick purple kayak"), 4, "حالة 5")
