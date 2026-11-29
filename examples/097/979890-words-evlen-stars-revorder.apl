# مثال 979890 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979890-words-evlen-stars-revorder.apl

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
    لو طول(w) % 2 == 0:
      r.أضف("*" + w + "*")
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("ocean light"), [], "حالة 2")
تأكد_يساوي(ف("window planet market night item the"), ["*item*", "*market*", "*planet*", "*window*"], "حالة 3")
تأكد_يساوي(ف("kayak brown over jumps night"), ["*over*"], "حالة 4")
تأكد_يساوي(ف("orange silver garden level radar the eye garden"), ["*garden*", "*garden*", "*silver*", "*orange*"], "حالة 5")
