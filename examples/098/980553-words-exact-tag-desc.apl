# مثال 980553 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق أول حرف مع الطول، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter exact, map tag, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980553-words-exact-tag-desc.apl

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
    لو طول(w) == 6:
      r.أضف(w[0] + str(طول(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("night tent dog"), [], "حالة 2")
تأكد_يساوي(ف("rocket silver summer summer summer"), ["s6", "s6", "s6", "s6", "r6"], "حالة 3")
تأكد_يساوي(ف("quick dog level banana bridge banana bridge"), ["b6", "b6", "b6", "b6"], "حالة 4")
تأكد_يساوي(ف("window over apple tent yellow fox night quick"), ["y6", "w6"], "حالة 5")
