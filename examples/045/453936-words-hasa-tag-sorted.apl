# مثال 453936 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرف مع الطول، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter hasa, map tag, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453936-words-hasa-tag-sorted.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("apple silver"), ["a5"], "حالة 2")
تأكد_يساوي(ف("eye purple river level level"), [], "حالة 3")
تأكد_يساوي(ف("brown rocket tent list garden dog silver data"), ["d4", "g6"], "حالة 4")
تأكد_يساوي(ف("orange rocket stone orange planet yellow market brown winter"), ["m6", "o6", "o6", "p6"], "حالة 5")
