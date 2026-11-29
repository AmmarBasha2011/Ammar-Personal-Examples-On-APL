# مثال 454812 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter late, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454812-words-late-stars-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("planet window list"), ["*planet*", "*window*"], "حالة 2")
تأكد_يساوي(ف("cloud planet purple window cloud"), ["*planet*", "*purple*", "*window*"], "حالة 3")
تأكد_يساوي(ف("night banana level silver star planet moon"), ["*moon*", "*night*", "*planet*", "*silver*", "*star*"], "حالة 4")
تأكد_يساوي(ف("quick yellow over code ocean purple cloud kayak"), ["*ocean*", "*over*", "*purple*", "*quick*", "*yellow*"], "حالة 5")
