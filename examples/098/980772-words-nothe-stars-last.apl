# مثال 980772 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter nothe, map stars, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980772-words-nothe-stars-last.apl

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
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("fox radar"), "*radar*", "حالة 2")
تأكد_يساوي(ف("forest noon data apple bridge"), "*bridge*", "حالة 3")
تأكد_يساوي(ف("orange item over river the stone quick"), "*quick*", "حالة 4")
تأكد_يساوي(ف("noon planet level the purple lazy"), "*lazy*", "حالة 5")
