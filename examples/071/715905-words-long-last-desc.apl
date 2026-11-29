# مثال 715905 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق آخر حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter long, map last, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715905-words-long-last-desc.apl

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
    لو طول(w) > 4:
      r.أضف(w[-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("kayak list"), ["k"], "حالة 2")
تأكد_يساوي(ف("lazy ocean level apple orange tree"), ["n", "l", "e", "e"], "حالة 3")
تأكد_يساوي(ف("bridge fox bridge code orange rocket banana"), ["t", "e", "e", "e", "a"], "حالة 4")
تأكد_يساوي(ف("ocean star lazy forest radar stone winter quick"), ["t", "r", "r", "n", "k", "e"], "حالة 5")
