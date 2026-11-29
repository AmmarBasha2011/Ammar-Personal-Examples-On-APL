# مثال 980665 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map last, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980665-words-nothe-last-desc.apl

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
    لو w != "the":
      r.أضف(w[-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("loop purple jumps"), ["s", "p", "e"], "حالة 2")
تأكد_يساوي(ف("list level light yellow purple code"), ["w", "t", "t", "l", "e", "e"], "حالة 3")
تأكد_يساوي(ف("fox night night market quick planet"), ["x", "t", "t", "t", "t", "k"], "حالة 4")
تأكد_يساوي(ف("planet rocket fox night orange apple level"), ["x", "t", "t", "t", "l", "e", "e"], "حالة 5")
