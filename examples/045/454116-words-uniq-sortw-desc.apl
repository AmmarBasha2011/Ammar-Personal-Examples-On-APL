# مثال 454116 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter uniq, map sortw, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454116-words-uniq-sortw-desc.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("over planet"), ["eorv", "aelnpt"], "حالة 2")
تأكد_يساوي(ف("eye rocket bridge light"), ["ghilt", "cekort", "bdegir"], "حالة 3")
تأكد_يساوي(ف("moon pencil tree eye dog summer apple"), ["dgo", "ceilnp"], "حالة 4")
تأكد_يساوي(ف("item apple fox tent yellow quick list"), ["ilst", "fox", "eimt", "cikqu"], "حالة 5")
