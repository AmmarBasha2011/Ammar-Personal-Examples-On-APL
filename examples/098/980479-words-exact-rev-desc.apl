# مثال 980479 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter exact, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980479-words-exact-rev-desc.apl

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
    لو طول(w) == 5:
      r.أضف(w[::-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("over moon"), [], "حالة 2")
تأكد_يساوي(ف("loop moon light quick"), ["thgil", "kciuq"], "حالة 3")
تأكد_يساوي(ف("pencil purple tree the lazy rocket kayak over"), ["kayak"], "حالة 4")
تأكد_يساوي(ف("over list brown moon summer orange summer yellow moon"), ["nworb"], "حالة 5")
