# مثال 980250 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter hasa, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980250-words-hasa-stars-sorted.apl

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
      r.أضف("*" + w + "*")
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("radar"), ["*radar*"], "حالة 2")
تأكد_يساوي(ف("orange stone tree moon"), ["*orange*"], "حالة 3")
تأكد_يساوي(ف("noon jumps lazy kayak window data forest bridge"), ["*data*", "*kayak*", "*lazy*"], "حالة 4")
تأكد_يساوي(ف("ocean fox moon yellow winter ocean stone cloud lazy"), ["*lazy*", "*ocean*", "*ocean*"], "حالة 5")
