# مثال 717014 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter hasa, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717014-words-hasa-stars-sorted.apl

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
تأكد_يساوي(ف("silver"), [], "حالة 2")
تأكد_يساوي(ف("bridge lazy tent quick"), ["*lazy*"], "حالة 3")
تأكد_يساوي(ف("over apple pencil river cloud jumps code quick"), ["*apple*"], "حالة 4")
تأكد_يساوي(ف("winter banana list river star river tent over"), ["*banana*", "*star*"], "حالة 5")
