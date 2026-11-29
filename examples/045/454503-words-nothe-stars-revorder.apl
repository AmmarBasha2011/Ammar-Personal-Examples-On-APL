# مثال 454503 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454503-words-nothe-stars-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("window noon eye"), ["*eye*", "*noon*", "*window*"], "حالة 2")
تأكد_يساوي(ف("tent item planet radar item summer"), ["*summer*", "*item*", "*radar*", "*planet*", "*item*", "*tent*"], "حالة 3")
تأكد_يساوي(ف("tree the planet over moon winter list"), ["*list*", "*winter*", "*moon*", "*over*", "*planet*", "*tree*"], "حالة 4")
تأكد_يساوي(ف("code kayak window yellow quick stone list tent moon"), ["*moon*", "*tent*", "*list*", "*stone*", "*quick*", "*yellow*", "*window*", "*kayak*", "*code*"], "حالة 5")
