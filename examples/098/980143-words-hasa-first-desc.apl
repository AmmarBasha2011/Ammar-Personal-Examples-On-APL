# مثال 980143 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter hasa, map first, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980143-words-hasa-first-desc.apl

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
      r.أضف(w[0])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("moon window"), [], "حالة 2")
تأكد_يساوي(ف("the jumps star pencil noon lazy"), ["s", "l"], "حالة 3")
تأكد_يساوي(ف("fox fox eye brown moon list"), [], "حالة 4")
تأكد_يساوي(ف("item winter yellow yellow orange tent apple eye over"), ["o", "a"], "حالة 5")
