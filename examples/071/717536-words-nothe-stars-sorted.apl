# مثال 717536 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717536-words-nothe-stars-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("dog window"), ["*dog*", "*window*"], "حالة 2")
تأكد_يساوي(ف("cloud jumps winter apple"), ["*apple*", "*cloud*", "*jumps*", "*winter*"], "حالة 3")
تأكد_يساوي(ف("planet window over code the"), ["*code*", "*over*", "*planet*", "*window*"], "حالة 4")
تأكد_يساوي(ف("the silver code tree star planet code eye purple"), ["*code*", "*code*", "*eye*", "*planet*", "*purple*", "*silver*", "*star*", "*tree*"], "حالة 5")
