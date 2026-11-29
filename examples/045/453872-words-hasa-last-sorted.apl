# مثال 453872 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق آخر حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter hasa, map last, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453872-words-hasa-last-sorted.apl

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
    لو "a" في w:
      r.أضف(w[-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("star light"), ["r"], "حالة 2")
تأكد_يساوي(ف("yellow banana tent silver"), ["a"], "حالة 3")
تأكد_يساوي(ف("loop stone night lazy star tree forest fox"), ["r", "y"], "حالة 4")
تأكد_يساوي(ف("radar garden ocean silver rocket banana quick apple jumps"), ["a", "e", "n", "n", "r"], "حالة 5")
