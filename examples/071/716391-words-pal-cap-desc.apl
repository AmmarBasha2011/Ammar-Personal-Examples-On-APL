# مثال 716391 — جملة: ناخد الكلمات المتماثلة، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter pal, map cap, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716391-words-pal-cap-desc.apl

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
    لو w == w[::-1]:
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("noon level"), ["Noon", "Level"], "حالة 2")
تأكد_يساوي(ف("the garden list banana cloud brown"), [], "حالة 3")
تأكد_يساوي(ف("lazy eye pencil lazy quick banana the summer"), ["Eye"], "حالة 4")
تأكد_يساوي(ف("noon tent market forest forest cloud river"), ["Noon"], "حالة 5")
