# مثال 980767 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980767-words-nothe-stars-sorted.apl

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
تأكد_يساوي(ف("light stone"), ["*light*", "*stone*"], "حالة 2")
تأكد_يساوي(ف("winter purple purple lazy moon silver"), ["*lazy*", "*moon*", "*purple*", "*purple*", "*silver*", "*winter*"], "حالة 3")
تأكد_يساوي(ف("cloud planet window quick star star tree"), ["*cloud*", "*planet*", "*quick*", "*star*", "*star*", "*tree*", "*window*"], "حالة 4")
تأكد_يساوي(ف("tent ocean stone apple over ocean"), ["*apple*", "*ocean*", "*ocean*", "*over*", "*stone*", "*tent*"], "حالة 5")
