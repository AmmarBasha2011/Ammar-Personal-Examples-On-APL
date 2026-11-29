# مثال 717539 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717539-words-nothe-stars-revorder.apl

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
تأكد_يساوي(ف("silver"), ["*silver*"], "حالة 2")
تأكد_يساوي(ف("over stone summer fox"), ["*fox*", "*summer*", "*stone*", "*over*"], "حالة 3")
تأكد_يساوي(ف("winter moon tent planet purple summer list jumps"), ["*jumps*", "*list*", "*summer*", "*purple*", "*planet*", "*tent*", "*moon*", "*winter*"], "حالة 4")
تأكد_يساوي(ف("the code stone window item tent jumps"), ["*jumps*", "*tent*", "*item*", "*window*", "*stone*", "*code*"], "حالة 5")
