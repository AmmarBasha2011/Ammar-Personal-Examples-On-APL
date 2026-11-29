# مثال 980256 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter hasa, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980256-words-hasa-stars-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("dog star window"), ["*star*"], "حالة 2")
تأكد_يساوي(ف("data ocean light over night winter"), ["*ocean*", "*data*"], "حالة 3")
تأكد_يساوي(ف("jumps orange list summer brown summer data lazy"), ["*orange*", "*lazy*", "*data*"], "حالة 4")
تأكد_يساوي(ف("bridge brown jumps quick tent summer item winter"), [], "حالة 5")
