# مثال 716397 — جملة: ناخد الكلمات المتماثلة، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter pal, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716397-words-pal-rev-desc.apl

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
      r.أضف(w[::-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("list item list"), [], "حالة 2")
تأكد_يساوي(ف("purple dog yellow planet list"), [], "حالة 3")
تأكد_يساوي(ف("fox winter dog pencil over eye"), ["eye"], "حالة 4")
تأكد_يساوي(ف("kayak river river summer winter quick silver moon kayak"), ["kayak", "kayak"], "حالة 5")
