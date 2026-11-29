# مثال 454504 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map stars, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454504-words-nothe-stars-first.apl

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
      r.أضف("*" + w + "*")
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tent"), "*tent*", "حالة 2")
تأكد_يساوي(ف("list forest light lazy ocean over"), "*list*", "حالة 3")
تأكد_يساوي(ف("garden market banana rocket yellow"), "*garden*", "حالة 4")
تأكد_يساوي(ف("kayak star apple over stone banana planet moon"), "*kayak*", "حالة 5")
