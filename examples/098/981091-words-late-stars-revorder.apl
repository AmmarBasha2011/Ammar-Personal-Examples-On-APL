# مثال 981091 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter late, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981091-words-late-stars-revorder.apl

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
    لو w[0] >= "m":
      r.أضف("*" + w + "*")
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("rocket"), ["*rocket*"], "حالة 2")
تأكد_يساوي(ف("bridge stone window silver fox bridge"), ["*silver*", "*window*", "*stone*"], "حالة 3")
تأكد_يساوي(ف("night light brown window purple ocean"), ["*ocean*", "*purple*", "*window*", "*night*"], "حالة 4")
تأكد_يساوي(ف("stone quick code winter moon bridge"), ["*moon*", "*winter*", "*quick*", "*stone*"], "حالة 5")
