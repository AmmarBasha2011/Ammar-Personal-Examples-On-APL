# مثال 716082 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter short, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716082-words-short-same-sorted.apl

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
    لو طول(w) < 5:
      r.أضف(w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("purple item light"), ["item"], "حالة 2")
تأكد_يساوي(ف("item loop window planet noon"), ["item", "loop", "noon"], "حالة 3")
تأكد_يساوي(ف("brown bridge fox night noon over purple code"), ["code", "fox", "noon", "over"], "حالة 4")
تأكد_يساوي(ف("radar night river lazy kayak ocean silver the"), ["lazy", "the"], "حالة 5")
