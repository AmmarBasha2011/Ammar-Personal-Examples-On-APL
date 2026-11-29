# مثال 453587 — جملة: ناخد الكلمات طولها زوجي، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter evlen, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453587-words-evlen-revup-desc.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[::-1].علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("river garden winter"), ["RETNIW", "NEDRAG"], "حالة 2")
تأكد_يساوي(ف("fox lazy winter ocean"), ["YZAL", "RETNIW"], "حالة 3")
تأكد_يساوي(ف("data orange banana ocean dog jumps jumps"), ["EGNARO", "ATAD", "ANANAB"], "حالة 4")
تأكد_يساوي(ف("star planet silver ocean orange data"), ["TENALP", "REVLIS", "RATS", "EGNARO", "ATAD"], "حالة 5")
