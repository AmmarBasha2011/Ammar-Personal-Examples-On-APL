# مثال 717860 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter late, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717860-words-late-stars-sorted.apl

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
تأكد_يساوي(ف("loop star kayak"), ["*star*"], "حالة 2")
تأكد_يساوي(ف("ocean the purple light bridge"), ["*ocean*", "*purple*", "*the*"], "حالة 3")
تأكد_يساوي(ف("light code tree eye the"), ["*the*", "*tree*"], "حالة 4")
تأكد_يساوي(ف("kayak star star list kayak loop level radar loop"), ["*radar*", "*star*", "*star*"], "حالة 5")
