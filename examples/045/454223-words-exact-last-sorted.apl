# مثال 454223 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق آخر حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter exact, map last, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454223-words-exact-last-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest"), [], "حالة 2")
تأكد_يساوي(ف("market kayak planet winter fox eye"), [], "حالة 3")
تأكد_يساوي(ف("apple market list purple night item eye"), ["m", "t"], "حالة 4")
تأكد_يساوي(ف("stone apple noon winter yellow purple pencil forest"), ["n"], "حالة 5")
