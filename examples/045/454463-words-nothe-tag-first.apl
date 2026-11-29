# مثال 454463 — جملة: ناخد الكلمات غير the، نطبّق أول حرف مع الطول، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map tag, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454463-words-nothe-tag-first.apl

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
      r.أضف(w[0] + str(طول(w)))
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("cloud noon"), "c5", "حالة 2")
تأكد_يساوي(ف("night loop purple moon dog"), "n5", "حالة 3")
تأكد_يساوي(ف("tent garden fox star light star forest item"), "t4", "حالة 4")
تأكد_يساوي(ف("kayak window yellow item winter the summer data"), "k5", "حالة 5")
