# مثال 717267 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق آخر حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter exact, map last, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717267-words-exact-last-desc.apl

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
    لو طول(w) == 4:
      r.أضف(w[-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("summer yellow loop"), ["p"], "حالة 2")
تأكد_يساوي(ف("planet forest garden quick item"), ["m"], "حالة 3")
تأكد_يساوي(ف("item kayak yellow item eye yellow level silver"), ["m", "m"], "حالة 4")
تأكد_يساوي(ف("data level tent rocket light moon silver light dog"), ["t", "n", "a"], "حالة 5")
