# مثال 717541 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter nothe, map stars, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717541-words-nothe-stars-last.apl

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
تأكد_يساوي(ف("orange"), "*orange*", "حالة 2")
تأكد_يساوي(ف("planet river bridge the silver list"), "*list*", "حالة 3")
تأكد_يساوي(ف("orange kayak silver list pencil"), "*pencil*", "حالة 4")
تأكد_يساوي(ف("tent silver dog over stone list radar window"), "*window*", "حالة 5")
