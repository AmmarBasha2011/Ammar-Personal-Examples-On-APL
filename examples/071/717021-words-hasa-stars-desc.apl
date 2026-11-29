# مثال 717021 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter hasa, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717021-words-hasa-stars-desc.apl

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
تأكد_يساوي(ف("market code over"), ["*market*"], "حالة 2")
تأكد_يساوي(ف("apple jumps ocean rocket window bridge"), ["*ocean*", "*apple*"], "حالة 3")
تأكد_يساوي(ف("ocean winter tent dog window market fox"), ["*ocean*", "*market*"], "حالة 4")
تأكد_يساوي(ف("winter cloud over light summer night night lazy"), ["*lazy*"], "حالة 5")
