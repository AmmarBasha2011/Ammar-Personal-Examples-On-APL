# مثال 453892 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرفين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter hasa, map two, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453892-words-hasa-two-desc.apl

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
      r.أضف(w[:2])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("lazy orange river"), ["or", "la"], "حالة 2")
تأكد_يساوي(ف("eye level tree radar orange"), ["ra", "or"], "حالة 3")
تأكد_يساوي(ف("rocket yellow tent tree rocket light tent"), [], "حالة 4")
تأكد_يساوي(ف("summer jumps tree yellow yellow summer code orange"), ["or"], "حالة 5")
