# مثال 454673 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter late, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454673-words-late-rev-desc.apl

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
    لو w[0] >= "m":
      r.أضف(w[::-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("market forest"), ["tekram"], "حالة 2")
تأكد_يساوي(ف("river data noon winter rocket fox"), ["tekcor", "revir", "retniw", "noon"], "حالة 3")
تأكد_يساوي(ف("rocket stone moon rocket level apple silver silver"), ["tekcor", "tekcor", "revlis", "revlis", "noom", "enots"], "حالة 4")
تأكد_يساوي(ف("night loop jumps market silver banana silver tree"), ["thgin", "tekram", "revlis", "revlis", "eert"], "حالة 5")
