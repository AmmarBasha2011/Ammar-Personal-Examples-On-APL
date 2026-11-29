# مثال 453210 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter vend, map first, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453210-words-vend-first-desc.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w[0])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("loop yellow"), [], "حالة 2")
تأكد_يساوي(ف("apple window planet stone lazy tree"), ["t", "s", "a"], "حالة 3")
تأكد_يساوي(ف("star summer quick light stone market code"), ["s", "c"], "حالة 4")
تأكد_يساوي(ف("item list tree lazy planet planet river over"), ["t"], "حالة 5")
